.class public abstract Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;
.super Ljava/lang/Object;
.source "SupplicantP2pIfaceHalAidlBase.java"

# interfaces
.implements Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;


# static fields
.field private static final HAL_INSTANCE_NAME:Ljava/lang/String;

.field private static final WPS_DEVICE_TYPE_PATTERN:Ljava/util/regex/Pattern;

.field private static sHalVerboseLoggingEnabled:Z

.field private static sVerboseLoggingEnabled:Z


# instance fields
.field private mCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;

.field private mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

.field protected mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

.field protected mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

.field protected mInitializationStarted:Z

.field private final mIsUsingMainlineSupplicant:Z

.field protected final mLock:Ljava/lang/Object;

.field private final mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

.field private mServiceVersion:I

.field protected mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

.field protected final mWifiInjector:Lcom/android/server/wifi/WifiInjector;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->HAL_INSTANCE_NAME:Ljava/lang/String;

    const/4 v0, 0x1

    .line 106
    sput-boolean v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->sVerboseLoggingEnabled:Z

    .line 107
    sput-boolean v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->sHalVerboseLoggingEnabled:Z

    .line 116
    const-string v0, "^(\\d{1,2})-([0-9a-fA-F]{8})-(\\d{1,2})$"

    .line 117
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->WPS_DEVICE_TYPE_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pMonitor;Lcom/android/server/wifi/WifiInjector;Z)V
    .registers 5

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 108
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mInitializationStarted:Z

    .line 119
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 123
    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    .line 124
    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    .line 127
    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;

    const/4 v0, -0x1

    .line 128
    iput v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mServiceVersion:I

    .line 134
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    .line 135
    iput-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 136
    iput-boolean p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    return-void
.end method

.method private addGroupWithConfigurationParams([BLjava/lang/String;IZI[BZ)Z
    .registers 10

    .line 1495
    const-string v0, "addGroupWithConfigurationParams"

    .line 1498
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;-><init>()V

    .line 1500
    iput-object p1, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;->ssid:[B

    .line 1501
    iput-object p2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;->passphrase:Ljava/lang/String;

    .line 1502
    iput-boolean p4, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;->isPersistent:Z

    .line 1503
    iput p5, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;->frequencyMHzOrBand:I

    .line 1504
    iput-object p6, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;->goInterfaceAddress:[B

    .line 1505
    iput-boolean p7, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;->joinExistingGroup:Z

    .line 1506
    invoke-static {p3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->p2pConfigConnectionTypeToSupplicantKeyMgmtMask(I)I

    move-result p1

    iput p1, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;->keyMgmtMask:I

    .line 1509
    :try_start_19
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->addGroupWithConfigurationParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_1e} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_19 .. :try_end_1e} :catch_20

    const/4 p0, 0x1

    return p0

    :catch_20
    move-exception p1

    goto :goto_24

    :catch_22
    move-exception p1

    goto :goto_28

    .line 1514
    :goto_24
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 1512
    :goto_28
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_2b
    const/4 p0, 0x0

    return p0
.end method

.method private addIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;
    .registers 6

    .line 249
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 250
    :try_start_3
    const-string v1, "addIface"

    .line 251
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 252
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 255
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->addP2pInterface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    move-result-object p0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_18
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    :try_start_16
    monitor-exit v0

    return-object p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_20

    .line 259
    :goto_1c
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 257
    :goto_20
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 261
    :goto_23
    monitor-exit v0

    return-object v3

    .line 262
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z
    .registers 5

    .line 359
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 360
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    if-nez p0, :cond_24

    .line 361
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", ISupplicantP2pIface is null"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 362
    monitor-exit v1

    return p0

    :catchall_22
    move-exception p0

    goto :goto_27

    :cond_24
    const/4 p0, 0x1

    .line 364
    monitor-exit v1

    return p0

    .line 365
    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_22

    throw p0
.end method

.method private configureExtListenWithParams(IILandroid/net/wifi/p2p/WifiP2pExtListenParams;)Z
    .registers 6

    .line 1650
    const-string v0, "configureExtListenWithParams"

    .line 1653
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pExtListenInfo;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pExtListenInfo;-><init>()V

    .line 1654
    iput p1, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pExtListenInfo;->periodMs:I

    .line 1655
    iput p2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pExtListenInfo;->intervalMs:I

    .line 1657
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p1

    if-eqz p1, :cond_23

    if-eqz p3, :cond_23

    .line 1658
    invoke-virtual {p3}, Landroid/net/wifi/p2p/WifiP2pExtListenParams;->getVendorData()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_23

    .line 1660
    invoke-virtual {p3}, Landroid/net/wifi/p2p/WifiP2pExtListenParams;->getVendorData()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/util/HalAidlUtil;->frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    move-result-object p1

    iput-object p1, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pExtListenInfo;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    .line 1664
    :cond_23
    :try_start_23
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->configureExtListenWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pExtListenInfo;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_28} :catch_2c
    .catch Landroid/os/ServiceSpecificException; {:try_start_23 .. :try_end_28} :catch_2a

    const/4 p0, 0x1

    return p0

    :catch_2a
    move-exception p1

    goto :goto_2e

    :catch_2c
    move-exception p1

    goto :goto_32

    .line 1669
    :goto_2e
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_35

    .line 1667
    :goto_32
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_35
    const/4 p0, 0x0

    return p0
.end method

.method private connectInternal(Landroid/net/wifi/p2p/WifiP2pConfig;ZLjava/lang/String;)Ljava/lang/String;
    .registers 27

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 839
    const-string v2, "Invalid group owner intent: "

    const-string v3, "Invalid WPS config method: "

    const-string v4, "Pin/Password is not set for AIDL bootstrapping method: "

    const-string v5, "Unrecognized pairing bootstrapping method: "

    iget-object v14, v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v14

    .line 840
    :try_start_f
    const-string v6, "connectInternal"

    .line 842
    const-string v7, ""

    .line 844
    const-string v8, ""

    .line 847
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 849
    invoke-direct {v1, v6}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v10

    const/4 v11, 0x0

    if-nez v10, :cond_26

    .line 850
    monitor-exit v14

    return-object v11

    :catchall_23
    move-exception v0

    goto/16 :goto_1b0

    :cond_26
    if-nez v0, :cond_31

    .line 853
    const-string v0, "SupplicantP2pIfaceHalAidlImpl"

    const-string v1, "Could not connect because config is null."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 854
    monitor-exit v14

    return-object v11

    .line 856
    :cond_31
    iget-object v10, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    if-nez v10, :cond_3e

    .line 857
    const-string v0, "SupplicantP2pIfaceHalAidlImpl"

    const-string v1, "Could not parse null mac address."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 858
    monitor-exit v14

    return-object v11

    .line 861
    :cond_3e
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v10

    const/4 v12, 0x1

    const/4 v13, -0x1

    const/4 v15, 0x0

    if-eqz v10, :cond_cc

    .line 862
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object v10

    if-eqz v10, :cond_cc

    .line 864
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingMethod()I

    move-result v3

    .line 863
    invoke-static {v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->convertPairingBootstrappingMethodToAidl(I)I

    move-result v3

    if-ne v3, v13, :cond_76

    .line 866
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 867
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object v0

    .line 868
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingMethod()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 866
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 869
    monitor-exit v14

    return-object v11

    .line 871
    :cond_76
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object v5

    .line 872
    invoke-virtual {v5}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingPassword()Ljava/lang/String;

    move-result-object v8

    if-ne v3, v12, :cond_8f

    .line 877
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_a8

    .line 879
    const-string v0, "SupplicantP2pIfaceHalAidlImpl"

    const-string v1, "Expected empty Pin/Password for opportunisticbootstrapping"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 881
    monitor-exit v14

    return-object v11

    .line 884
    :cond_8f
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a8

    .line 885
    const-string v0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 887
    monitor-exit v14

    return-object v11

    .line 891
    :cond_a8
    iget v4, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerBand:I

    if-eqz v4, :cond_be

    iget v4, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerBand:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_be

    iget v4, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerBand:I

    const/4 v5, 0x5

    if-eq v4, v5, :cond_be

    iget v4, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerBand:I

    const/4 v5, 0x6

    if-eq v4, v5, :cond_be

    .line 893
    iget v4, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerBand:I

    goto :goto_bf

    :cond_be
    move v4, v15

    .line 895
    :goto_bf
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    .line 899
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->isAuthorizeConnectionFromPeerEnabled()Z

    move-result v5

    move/from16 v18, v13

    :goto_c8
    move-object/from16 v19, v7

    move-object v10, v8

    goto :goto_11d

    .line 901
    :cond_cc
    iget-object v4, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget v5, v4, Landroid/net/wifi/WpsInfo;->setup:I

    if-nez v5, :cond_e3

    iget-object v4, v4, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_e3

    .line 902
    const-string v0, "SupplicantP2pIfaceHalAidlImpl"

    const-string v1, "Expected empty pin for PBC."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 903
    monitor-exit v14

    return-object v11

    .line 905
    :cond_e3
    iget-object v4, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget v4, v4, Landroid/net/wifi/WpsInfo;->setup:I

    invoke-direct {v1, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->wpsInfoToConfigMethod(I)I

    move-result v4

    if-ne v4, v13, :cond_104

    .line 907
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget v0, v0, Landroid/net/wifi/WpsInfo;->setup:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 908
    monitor-exit v14

    return-object v11

    .line 911
    :cond_104
    iget-object v3, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget-object v3, v3, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_112

    const-string v3, ""

    :goto_110
    move-object v7, v3

    goto :goto_117

    :cond_112
    iget-object v3, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget-object v3, v3, Landroid/net/wifi/WpsInfo;->pin:Ljava/lang/String;
    :try_end_116
    .catchall {:try_start_f .. :try_end_116} :catchall_23

    goto :goto_110

    :goto_117
    move/from16 v18, v4

    move v3, v15

    move v4, v3

    move v5, v4

    goto :goto_c8

    .line 916
    :goto_11d
    :try_start_11d
    iget-object v7, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-static {v7}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v17
    :try_end_123
    .catch Ljava/lang/IllegalArgumentException; {:try_start_11d .. :try_end_123} :catch_1a6
    .catchall {:try_start_11d .. :try_end_123} :catchall_23

    .line 922
    :try_start_123
    iget v7, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->netId:I

    const/4 v8, -0x2

    if-ne v7, v8, :cond_12b

    move/from16 v21, v12

    goto :goto_12d

    :cond_12b
    move/from16 v21, v15

    .line 924
    :goto_12d
    iget v7, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    if-ltz v7, :cond_191

    const/16 v8, 0xf

    if-le v7, v8, :cond_136

    goto :goto_191

    .line 929
    :cond_136
    iget-boolean v2, v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v2, :cond_15f

    invoke-virtual {v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v2
    :try_end_13e
    .catchall {:try_start_123 .. :try_end_13e} :catchall_23

    const/4 v7, 0x3

    if-lt v2, v7, :cond_142

    goto :goto_15f

    .line 941
    :cond_142
    :try_start_142
    iget-object v2, v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    iget v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    move/from16 v20, p2

    move/from16 v22, v0

    move-object/from16 v16, v2

    invoke-interface/range {v16 .. v22}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->connect([BILjava/lang/String;ZZI)Ljava/lang/String;

    move-result-object v0
    :try_end_150
    .catch Landroid/os/RemoteException; {:try_start_142 .. :try_end_150} :catch_154
    .catch Landroid/os/ServiceSpecificException; {:try_start_142 .. :try_end_150} :catch_152
    .catchall {:try_start_142 .. :try_end_150} :catchall_23

    :try_start_150
    monitor-exit v14

    return-object v0

    :catch_152
    move-exception v0

    goto :goto_156

    :catch_154
    move-exception v0

    goto :goto_15a

    .line 947
    :goto_156
    invoke-virtual {v1, v0, v6}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_15d

    .line 945
    :goto_15a
    invoke-virtual {v1, v0, v6}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 949
    :goto_15d
    monitor-exit v14

    return-object v11

    .line 930
    :cond_15f
    :goto_15f
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v2

    if-eqz v2, :cond_179

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getVendorData()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_179

    .line 931
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getVendorData()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_179

    .line 932
    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;->getVendorData()Ljava/util/List;

    move-result-object v9

    :cond_179
    move-object v8, v9

    .line 934
    iget v7, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    move/from16 v2, p2

    move-object/from16 v13, p3

    move v9, v3

    move v11, v4

    move v12, v5

    move-object/from16 v3, v17

    move/from16 v4, v18

    move-object/from16 v5, v19

    move/from16 v6, v21

    invoke-direct/range {v1 .. v13}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->connectWithParams(Z[BILjava/lang/String;ZILjava/util/List;ILjava/lang/String;IZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    monitor-exit v14

    return-object v0

    .line 925
    :cond_191
    :goto_191
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 926
    monitor-exit v14

    return-object v11

    :catch_1a6
    move-exception v0

    .line 918
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v2, "Could not parse peer mac address."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 919
    monitor-exit v14

    return-object v11

    .line 950
    :goto_1b0
    monitor-exit v14
    :try_end_1b1
    .catchall {:try_start_150 .. :try_end_1b1} :catchall_23

    throw v0
.end method

.method private connectWithParams(Z[BILjava/lang/String;ZILjava/util/List;ILjava/lang/String;IZLjava/lang/String;)Ljava/lang/String;
    .registers 16

    .line 800
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 801
    :try_start_3
    const-string v1, "connectWithParams"

    .line 804
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;-><init>()V

    .line 805
    iput-boolean p1, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;->joinExistingGroup:Z

    .line 806
    iput-object p2, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;->peerAddress:[B

    .line 807
    iput p3, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;->provisionMethod:I

    .line 808
    iput-object p4, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;->preSelectedPin:Ljava/lang/String;

    .line 809
    iput-boolean p5, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;->persistent:Z

    .line 810
    iput p6, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;->goIntent:I

    .line 812
    invoke-interface {p7}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_25

    .line 813
    invoke-static {p7}, Lcom/android/server/wifi/util/HalAidlUtil;->frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    move-result-object p1

    iput-object p1, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    goto :goto_25

    :catchall_23
    move-exception p0

    goto :goto_52

    .line 815
    :cond_25
    :goto_25
    iget-boolean p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez p1, :cond_30

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result p1

    const/4 p2, 0x4

    if-lt p1, p2, :cond_3c

    :cond_30
    if-eqz p8, :cond_3c

    .line 817
    iput p8, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;->pairingBootstrappingMethod:I

    .line 818
    iput-object p9, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;->password:Ljava/lang/String;

    .line 819
    iput p10, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;->frequencyMHz:I

    .line 820
    iput-boolean p11, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;->authorizeConnectionFromPeer:Z

    .line 821
    iput-object p12, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;->groupInterfaceName:Ljava/lang/String;
    :try_end_3c
    .catchall {:try_start_3 .. :try_end_3c} :catchall_23

    .line 826
    :cond_3c
    :try_start_3c
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->connectWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pConnectInfo;)Ljava/lang/String;

    move-result-object p0
    :try_end_42
    .catch Landroid/os/RemoteException; {:try_start_3c .. :try_end_42} :catch_46
    .catch Landroid/os/ServiceSpecificException; {:try_start_3c .. :try_end_42} :catch_44
    .catchall {:try_start_3c .. :try_end_42} :catchall_23

    :try_start_42
    monitor-exit v0

    return-object p0

    :catch_44
    move-exception p1

    goto :goto_48

    :catch_46
    move-exception p1

    goto :goto_4c

    .line 830
    :goto_48
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_4f

    .line 828
    :goto_4c
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 832
    :goto_4f
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 833
    :goto_52
    monitor-exit v0
    :try_end_53
    .catchall {:try_start_42 .. :try_end_53} :catchall_23

    throw p0
.end method

.method private convertInformationElementSetToBytes(Ljava/util/Set;)[B
    .registers 5

    const/4 p0, 0x0

    .line 3173
    :try_start_1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 3174
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/ScanResult$InformationElement;

    .line 3175
    iget v2, v1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    int-to-byte v2, v2

    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 3176
    iget-object v2, v1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v2, v2

    int-to-byte v2, v2

    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 3177
    iget-object v1, v1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    goto :goto_a

    .line 3179
    :cond_29
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_2d} :catch_2d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_2d} :catch_2d

    :catch_2d
    return-object p0
.end method

.method protected static convertPairingBootstrappingMethodToAidl(I)I
    .registers 3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2a

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2a

    const/4 v0, 0x4

    if-eq p0, v0, :cond_2a

    const/16 v0, 0x8

    if-eq p0, v0, :cond_2a

    const/16 v0, 0x10

    if-eq p0, v0, :cond_2a

    const/16 v0, 0x20

    if-eq p0, v0, :cond_2a

    .line 1138
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported pairingBootstrappingMethod: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantP2pIfaceHalAidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_2a
    return v0
.end method

.method private createGroupOwner(IZZ)Z
    .registers 6

    .line 1415
    const-string v0, "createGroupOwner"

    .line 1418
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pCreateGroupOwnerInfo;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pCreateGroupOwnerInfo;-><init>()V

    .line 1420
    iput-boolean p2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pCreateGroupOwnerInfo;->persistent:Z

    .line 1421
    iput p1, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pCreateGroupOwnerInfo;->persistentNetworkId:I

    .line 1422
    iput-boolean p3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pCreateGroupOwnerInfo;->isP2pV2:Z

    .line 1424
    :try_start_d
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->createGroupOwner(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pCreateGroupOwnerInfo;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_12} :catch_16
    .catch Landroid/os/ServiceSpecificException; {:try_start_d .. :try_end_12} :catch_14

    const/4 p0, 0x1

    return p0

    :catch_14
    move-exception p1

    goto :goto_18

    :catch_16
    move-exception p1

    goto :goto_1c

    .line 1429
    :goto_18
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_1f

    .line 1427
    :goto_1c
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_1f
    const/4 p0, 0x0

    return p0
.end method

.method public static enableVerboseLogging(ZZ)V
    .registers 2

    .line 163
    sput-boolean p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->sVerboseLoggingEnabled:Z

    .line 164
    sput-boolean p1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->sHalVerboseLoggingEnabled:Z

    .line 165
    invoke-static {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->enableVerboseLogging(ZZ)V

    return-void
.end method

.method private static frameworkToHalScanType(I)I
    .registers 3

    if-eqz p0, :cond_1e

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1d

    .line 542
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid discovery scan type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantP2pIfaceHalAidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_1d
    return v0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method private getNetwork(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;
    .registers 6

    .line 2296
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2297
    :try_start_3
    const-string v1, "getNetwork"

    .line 2298
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2299
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2302
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->getNetwork(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;

    move-result-object p0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_18
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    :try_start_16
    monitor-exit v0

    return-object p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_20

    .line 2306
    :goto_1c
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 2304
    :goto_20
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2308
    :goto_23
    monitor-exit v0

    return-object v3

    .line 2309
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private listNetworks()[I
    .registers 5

    .line 2273
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2274
    :try_start_3
    const-string v1, "listNetworks"

    .line 2275
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2276
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2279
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->listNetworks()[I

    move-result-object p0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_18
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    :try_start_16
    monitor-exit v0

    return-object p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_20

    .line 2283
    :goto_1c
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 2281
    :goto_20
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2285
    :goto_23
    monitor-exit v0

    return-object v3

    .line 2286
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private static p2pConfigConnectionTypeToSupplicantKeyMgmtMask(I)I
    .registers 3

    .line 0
    const/4 v0, 0x2

    if-ne v0, p0, :cond_6

    const/16 p0, 0x400

    return p0

    :cond_6
    const/4 v1, 0x1

    if-ne v1, p0, :cond_c

    const/16 p0, 0x402

    return p0

    :cond_c
    return v0
.end method

.method private provisionDiscoveryWithParams([BII)Z
    .registers 6

    .line 1104
    const-string v0, "provisionDiscoveryWithParams"

    .line 1107
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;-><init>()V

    .line 1108
    iput-object p1, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;->peerMacAddress:[B

    .line 1109
    iput p2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;->provisionMethod:I

    .line 1110
    iput p3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;->pairingBootstrappingMethod:I

    .line 1112
    :try_start_d
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->provisionDiscoveryWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_12} :catch_16
    .catch Landroid/os/ServiceSpecificException; {:try_start_d .. :try_end_12} :catch_14

    const/4 p0, 0x1

    return p0

    :catch_14
    move-exception p1

    goto :goto_18

    :catch_16
    move-exception p1

    goto :goto_1c

    .line 1117
    :goto_18
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_1f

    .line 1115
    :goto_1c
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_1f
    const/4 p0, 0x0

    return p0
.end method

.method private reinvokePersistentGroupWithParams([BII)Z
    .registers 6

    .line 1322
    const-string v0, "reinvokePersistentGroupWithParams"

    .line 1323
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;-><init>()V

    .line 1324
    iput-object p1, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;->peerMacAddress:[B

    .line 1325
    iput p2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;->persistentNetworkId:I

    .line 1326
    iput p3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;->deviceIdentityEntryId:I

    .line 1328
    :try_start_d
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->reinvokePersistentGroup(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_12} :catch_16
    .catch Landroid/os/ServiceSpecificException; {:try_start_d .. :try_end_12} :catch_14

    const/4 p0, 0x1

    return p0

    :catch_14
    move-exception p1

    goto :goto_18

    :catch_16
    move-exception p1

    goto :goto_1c

    .line 1333
    :goto_18
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_1f

    .line 1331
    :goto_1c
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_1f
    const/4 p0, 0x0

    return p0
.end method

.method private static scanResultBandMaskToSupplicantHalWifiBandMask(I)I
    .registers 3

    .line 0
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_d

    or-int/lit8 v0, v0, 0x2

    :cond_d
    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_14

    or-int/lit8 p0, v0, 0x4

    return p0

    :cond_14
    return v0
.end method

.method public static serviceDeclared()Z
    .registers 1

    .line 313
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 316
    :cond_8
    sget-object v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->HAL_INSTANCE_NAME:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/ServiceManager;->isDeclared(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private setDebugParams(IZZ)Z
    .registers 8

    .line 187
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 188
    :try_start_3
    const-string v1, "setDebugParams"

    .line 189
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 190
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 193
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v2, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->setDebugParams(IZZ)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 194
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_20

    .line 198
    :goto_1c
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 196
    :goto_20
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 200
    :goto_23
    monitor-exit v0

    return v3

    .line 201
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private static stringToWpsConfigMethod(Ljava/lang/String;)S
    .registers 8

    .line 3191
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    sparse-switch v0, :sswitch_data_ec

    goto/16 :goto_bd

    :sswitch_13
    const-string v0, "int_nfc_token"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto/16 :goto_bd

    :cond_1d
    const/16 v6, 0xd

    goto/16 :goto_bd

    :sswitch_21
    const-string v0, "display"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    goto/16 :goto_bd

    :cond_2b
    const/16 v6, 0xc

    goto/16 :goto_bd

    :sswitch_2f
    const-string v0, "physical_push_button"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    goto/16 :goto_bd

    :cond_39
    const/16 v6, 0xb

    goto/16 :goto_bd

    :sswitch_3d
    const-string v0, "ext_nfc_token"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    goto/16 :goto_bd

    :cond_47
    const/16 v6, 0xa

    goto/16 :goto_bd

    :sswitch_4b
    const-string v0, "label"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_55

    goto/16 :goto_bd

    :cond_55
    const/16 v6, 0x9

    goto/16 :goto_bd

    :sswitch_59
    const-string v0, "usba"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    goto/16 :goto_bd

    :cond_63
    move v6, v1

    goto/16 :goto_bd

    :sswitch_66
    const-string v0, "p2ps"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6f

    goto :goto_bd

    :cond_6f
    const/4 v6, 0x7

    goto :goto_bd

    :sswitch_71
    const-string v0, "push_button"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7a

    goto :goto_bd

    :cond_7a
    const/4 v6, 0x6

    goto :goto_bd

    :sswitch_7c
    const-string v0, "nfc_interface"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_85

    goto :goto_bd

    :cond_85
    const/4 v6, 0x5

    goto :goto_bd

    :sswitch_87
    const-string v0, "physical_display"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_90

    goto :goto_bd

    :cond_90
    move v6, v2

    goto :goto_bd

    :sswitch_92
    const-string v0, "virtual_display"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9b

    goto :goto_bd

    :cond_9b
    const/4 v6, 0x3

    goto :goto_bd

    :sswitch_9d
    const-string v0, "keypad"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a6

    goto :goto_bd

    :cond_a6
    move v6, v3

    goto :goto_bd

    :sswitch_a8
    const-string v0, "ethernet"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b1

    goto :goto_bd

    :cond_b1
    move v6, v4

    goto :goto_bd

    :sswitch_b3
    const-string v0, "virtual_push_button"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bc

    goto :goto_bd

    :cond_bc
    move v6, v5

    :goto_bd
    packed-switch v6, :pswitch_data_126

    .line 3221
    const-string v0, "Invalid WPS config method: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return v5

    :pswitch_ca
    const/16 p0, 0x20

    return p0

    :pswitch_cd
    return v1

    :pswitch_ce
    const/16 p0, 0x480

    return p0

    :pswitch_d1
    const/16 p0, 0x10

    return p0

    :pswitch_d4
    return v2

    :pswitch_d5
    return v4

    :pswitch_d6
    const/16 p0, 0x1000

    return p0

    :pswitch_d9
    const/16 p0, 0x80

    return p0

    :pswitch_dc
    const/16 p0, 0x40

    return p0

    :pswitch_df
    const/16 p0, 0x4008

    return p0

    :pswitch_e2
    const/16 p0, 0x2008

    return p0

    :pswitch_e5
    const/16 p0, 0x100

    return p0

    :pswitch_e8
    return v3

    :pswitch_e9
    const/16 p0, 0x280

    return p0

    :sswitch_data_ec
    .sparse-switch
        -0x6a36973d -> :sswitch_b3
        -0x5499b029 -> :sswitch_a8
        -0x43a17e2c -> :sswitch_9d
        -0x24a05c72 -> :sswitch_92
        -0x1f2626a6 -> :sswitch_87
        -0x1943c85b -> :sswitch_7c
        -0x18d6dc09 -> :sswitch_71
        0x33b345 -> :sswitch_66
        0x36eb5d -> :sswitch_59
        0x61f7ef4 -> :sswitch_4b
        0xab4a9c7 -> :sswitch_3d
        0x445bd88f -> :sswitch_2f
        0x63a518c2 -> :sswitch_21
        0x77d04e15 -> :sswitch_13
    .end sparse-switch

    :pswitch_data_126
    .packed-switch 0x0
        :pswitch_e9
        :pswitch_e8
        :pswitch_e5
        :pswitch_e2
        :pswitch_df
        :pswitch_dc
        :pswitch_d9
        :pswitch_d6
        :pswitch_d5
        :pswitch_d4
        :pswitch_d1
        :pswitch_ce
        :pswitch_cd
        :pswitch_ca
    .end packed-switch
.end method

.method private wpsInfoToConfigMethod(I)I
    .registers 3

    if-eqz p1, :cond_20

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1f

    const/4 p0, 0x2

    if-eq p1, p0, :cond_1f

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1f

    .line 393
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported WPS provision method: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_1f
    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public authorizeConnectRequestOnGroupOwner(Landroid/net/wifi/p2p/WifiP2pConfig;Ljava/lang/String;)Z
    .registers 5

    .line 965
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 966
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "authorizeConnectRequestOnGroupOwner: group owner interface is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 969
    :cond_f
    invoke-direct {p0, p1, v1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->connectInternal(Landroid/net/wifi/p2p/WifiP2pConfig;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_17
    return v1
.end method

.method public cancelConnect()Z
    .registers 5

    .line 1002
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1003
    :try_start_3
    const-string v1, "cancelConnect"

    .line 1004
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 1005
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1008
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->cancelConnect()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1009
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_20

    .line 1013
    :goto_1c
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 1011
    :goto_20
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1015
    :goto_23
    monitor-exit v0

    return v3

    .line 1016
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public cancelServiceDiscovery(Ljava/lang/String;)Z
    .registers 9

    .line 1973
    const-string v0, "Service discovery identifier invalid: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1974
    :try_start_5
    const-string v2, "cancelServiceDiscovery"

    .line 1975
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_12

    .line 1976
    monitor-exit v1

    return v4

    :catchall_10
    move-exception p0

    goto :goto_42

    :cond_12
    if-nez p1, :cond_1d

    .line 1979
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Received a null service discovery identifier."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1980
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_5 .. :try_end_1c} :catchall_10

    return v4

    .line 1985
    :cond_1d
    :try_start_1d
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5
    :try_end_21
    .catch Ljava/lang/NumberFormatException; {:try_start_1d .. :try_end_21} :catch_36
    .catchall {:try_start_1d .. :try_end_21} :catchall_10

    .line 1992
    :try_start_21
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v5, v6}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->cancelServiceDiscovery(J)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_26} :catch_2b
    .catch Landroid/os/ServiceSpecificException; {:try_start_21 .. :try_end_26} :catch_29
    .catchall {:try_start_21 .. :try_end_26} :catchall_10

    const/4 p0, 0x1

    .line 1993
    :try_start_27
    monitor-exit v1

    return p0

    :catch_29
    move-exception p1

    goto :goto_2d

    :catch_2b
    move-exception p1

    goto :goto_31

    .line 1997
    :goto_2d
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_34

    .line 1995
    :goto_31
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1999
    :goto_34
    monitor-exit v1

    return v4

    :catch_36
    move-exception p0

    .line 1987
    const-string v2, "SupplicantP2pIfaceHalAidlImpl"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1988
    monitor-exit v1

    return v4

    .line 2000
    :goto_42
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_27 .. :try_end_43} :catchall_10

    throw p0
.end method

.method protected checkSupplicantAndLogFailure(Ljava/lang/String;)Z
    .registers 5

    .line 346
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 347
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    if-nez p0, :cond_24

    .line 348
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", ISupplicant is null"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 349
    monitor-exit v1

    return p0

    :catchall_22
    move-exception p0

    goto :goto_27

    :cond_24
    const/4 p0, 0x1

    .line 351
    monitor-exit v1

    return p0

    .line 352
    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_22

    throw p0
.end method

.method public configureEapolIpAddressAllocationParams(IIII)Z
    .registers 9

    .line 2921
    iget-boolean v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    const/4 v1, 0x0

    if-nez v0, :cond_d

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_d

    return v1

    .line 2924
    :cond_d
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2925
    :try_start_10
    const-string v2, "configureEapolIpAddressAllocationParams"

    .line 2926
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1c

    .line 2927
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_10 .. :try_end_19} :catchall_1a

    return v1

    :catchall_1a
    move-exception p0

    goto :goto_31

    .line 2930
    :cond_1c
    :try_start_1c
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v3, p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->configureEapolIpAddressAllocationParams(IIII)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_21} :catch_26
    .catch Landroid/os/ServiceSpecificException; {:try_start_1c .. :try_end_21} :catch_24
    .catchall {:try_start_1c .. :try_end_21} :catchall_1a

    const/4 p0, 0x1

    .line 2932
    :try_start_22
    monitor-exit v0

    return p0

    :catch_24
    move-exception p1

    goto :goto_28

    :catch_26
    move-exception p1

    goto :goto_2c

    .line 2936
    :goto_28
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2f

    .line 2934
    :goto_2c
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2938
    :goto_2f
    monitor-exit v0

    return v1

    .line 2939
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_22 .. :try_end_32} :catchall_1a

    throw p0
.end method

.method public configureExtListen(ZIILandroid/net/wifi/p2p/WifiP2pExtListenParams;)Z
    .registers 10

    .line 1608
    const-string v0, "Invalid parameters supplied to configureExtListen: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1609
    :try_start_5
    const-string v2, "configureExtListen"

    .line 1610
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_12

    .line 1611
    monitor-exit v1

    return v4

    :catchall_10
    move-exception p0

    goto :goto_63

    :cond_12
    if-eqz p1, :cond_18

    if-ge p3, p2, :cond_18

    .line 1614
    monitor-exit v1

    return v4

    :cond_18
    if-nez p1, :cond_1c

    move p2, v4

    move p3, p2

    :cond_1c
    if-ltz p2, :cond_48

    if-gez p3, :cond_21

    goto :goto_48

    .line 1631
    :cond_21
    iget-boolean p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez p1, :cond_42

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result p1
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_10

    const/4 v0, 0x3

    if-lt p1, v0, :cond_2d

    goto :goto_42

    .line 1637
    :cond_2d
    :try_start_2d
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->configureExtListen(II)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_32} :catch_37
    .catch Landroid/os/ServiceSpecificException; {:try_start_2d .. :try_end_32} :catch_35
    .catchall {:try_start_2d .. :try_end_32} :catchall_10

    const/4 p0, 0x1

    .line 1638
    :try_start_33
    monitor-exit v1

    return p0

    :catch_35
    move-exception p1

    goto :goto_39

    :catch_37
    move-exception p1

    goto :goto_3d

    .line 1642
    :goto_39
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_40

    .line 1640
    :goto_3d
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1644
    :goto_40
    monitor-exit v1

    return v4

    .line 1632
    :cond_42
    :goto_42
    invoke-direct {p0, p2, p3, p4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->configureExtListenWithParams(IILandroid/net/wifi/p2p/WifiP2pExtListenParams;)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 1626
    :cond_48
    :goto_48
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1628
    monitor-exit v1

    return v4

    .line 1645
    :goto_63
    monitor-exit v1
    :try_end_64
    .catchall {:try_start_33 .. :try_end_64} :catchall_10

    throw p0
.end method

.method public connect(Landroid/net/wifi/p2p/WifiP2pConfig;Z)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    .line 987
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->connectInternal(Landroid/net/wifi/p2p/WifiP2pConfig;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public deregisterDeathHandler()Z
    .registers 4

    .line 3279
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3280
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    if-nez v1, :cond_11

    .line 3281
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v2, "No Death handler present"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_17

    :cond_11
    :goto_11
    const/4 v1, 0x0

    .line 3283
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    const/4 p0, 0x1

    .line 3284
    monitor-exit v0

    return p0

    .line 3285
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public enableWfd(Z)Z
    .registers 6

    .line 2187
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2188
    :try_start_3
    const-string v1, "enableWfd"

    .line 2189
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2190
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2193
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->enableWfd(Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2194
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_20

    .line 2198
    :goto_1c
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 2196
    :goto_20
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2200
    :goto_23
    monitor-exit v0

    return v3

    .line 2201
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public find(I)Z
    .registers 3

    const/4 v0, 0x0

    .line 459
    invoke-virtual {p0, v0, v0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->find(III)Z

    move-result p0

    return p0
.end method

.method public find(III)Z
    .registers 12

    .line 486
    const-string v0, "Invalid scan type: "

    const-string v1, "Specified freq for scan type:"

    const-string v2, "Invalid freq value: "

    const-string v3, "Invalid timeout value: "

    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 487
    :try_start_b
    const-string v5, "find"

    .line 488
    invoke-direct {p0, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x0

    if-nez v6, :cond_19

    .line 489
    monitor-exit v4

    return v7

    :catchall_16
    move-exception p0

    goto/16 :goto_a0

    :cond_19
    if-gez p3, :cond_2e

    .line 492
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    monitor-exit v4

    return v7

    :cond_2e
    if-gez p2, :cond_43

    .line 496
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    monitor-exit v4

    return v7

    :cond_43
    const/4 v2, 0x2

    if-eqz p2, :cond_5b

    if-eq p1, v2, :cond_5b

    .line 501
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    monitor-exit v4
    :try_end_5a
    .catchall {:try_start_b .. :try_end_5a} :catchall_16

    return v7

    :cond_5b
    const/4 v1, 0x1

    if-eqz p1, :cond_90

    if-eq p1, v1, :cond_8a

    if-eq p1, v2, :cond_79

    .line 520
    :try_start_62
    const-string p2, "SupplicantP2pIfaceHalAidlImpl"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_73
    .catch Landroid/os/RemoteException; {:try_start_62 .. :try_end_73} :catch_77
    .catch Landroid/os/ServiceSpecificException; {:try_start_62 .. :try_end_73} :catch_75
    .catchall {:try_start_62 .. :try_end_73} :catchall_16

    .line 521
    :try_start_73
    monitor-exit v4
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_16

    return v7

    :catch_75
    move-exception p1

    goto :goto_97

    :catch_77
    move-exception p1

    goto :goto_9b

    :cond_79
    if-nez p2, :cond_84

    .line 514
    :try_start_7b
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string p2, "Unspecified freq for WIFI_P2P_SCAN_SINGLE_FREQ"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_82
    .catch Landroid/os/RemoteException; {:try_start_7b .. :try_end_82} :catch_77
    .catch Landroid/os/ServiceSpecificException; {:try_start_7b .. :try_end_82} :catch_75
    .catchall {:try_start_7b .. :try_end_82} :catchall_16

    .line 515
    :try_start_82
    monitor-exit v4
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_16

    return v7

    .line 517
    :cond_84
    :try_start_84
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->findOnSpecificFrequency(II)V

    goto :goto_95

    .line 510
    :cond_8a
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->findOnSocialChannels(I)V

    goto :goto_95

    .line 507
    :cond_90
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->find(I)V
    :try_end_95
    .catch Landroid/os/RemoteException; {:try_start_84 .. :try_end_95} :catch_77
    .catch Landroid/os/ServiceSpecificException; {:try_start_84 .. :try_end_95} :catch_75
    .catchall {:try_start_84 .. :try_end_95} :catchall_16

    .line 523
    :goto_95
    :try_start_95
    monitor-exit v4

    return v1

    .line 527
    :goto_97
    invoke-virtual {p0, p1, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_9e

    .line 525
    :goto_9b
    invoke-virtual {p0, p1, v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 529
    :goto_9e
    monitor-exit v4

    return v7

    .line 530
    :goto_a0
    monitor-exit v4
    :try_end_a1
    .catchall {:try_start_95 .. :try_end_a1} :catchall_16

    throw p0
.end method

.method public findWithParams(Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;I)Z
    .registers 10

    .line 553
    const-string v0, "Invalid freq value: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 554
    :try_start_5
    const-string v2, "findWithParams"

    .line 555
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_13

    .line 556
    monitor-exit v1

    return v4

    :catchall_10
    move-exception p0

    goto/16 :goto_90

    .line 558
    :cond_13
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v3

    const/4 v5, 0x3

    if-ge v3, v5, :cond_2c

    iget-boolean v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v3, :cond_2c

    .line 560
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;->getScanType()I

    move-result v0

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;->getFrequencyMhz()I

    move-result p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->find(III)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 563
    :cond_2c
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDiscoveryInfo;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDiscoveryInfo;-><init>()V

    .line 564
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;->getScanType()I

    move-result v5

    invoke-static {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->frameworkToHalScanType(I)I

    move-result v5

    iput v5, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDiscoveryInfo;->scanType:I

    .line 565
    iput p2, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDiscoveryInfo;->timeoutInSec:I

    .line 566
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;->getFrequencyMhz()I

    move-result p2

    iput p2, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDiscoveryInfo;->frequencyMhz:I

    .line 567
    iget v5, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDiscoveryInfo;->scanType:I

    const/4 v6, -0x1

    if-ne v5, v6, :cond_4a

    .line 568
    monitor-exit v1

    return v4

    :cond_4a
    if-gez p2, :cond_61

    .line 571
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDiscoveryInfo;->frequencyMhz:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    monitor-exit v1

    return v4

    .line 575
    :cond_61
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p2

    if-eqz p2, :cond_7b

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;->getVendorData()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_7b

    .line 577
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;->getVendorData()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/util/HalAidlUtil;->frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    move-result-object p1

    iput-object p1, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDiscoveryInfo;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;
    :try_end_7b
    .catchall {:try_start_5 .. :try_end_7b} :catchall_10

    .line 581
    :cond_7b
    :try_start_7b
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->findWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDiscoveryInfo;)V
    :try_end_80
    .catch Landroid/os/RemoteException; {:try_start_7b .. :try_end_80} :catch_85
    .catch Landroid/os/ServiceSpecificException; {:try_start_7b .. :try_end_80} :catch_83
    .catchall {:try_start_7b .. :try_end_80} :catchall_10

    const/4 p0, 0x1

    .line 582
    :try_start_81
    monitor-exit v1

    return p0

    :catch_83
    move-exception p1

    goto :goto_87

    :catch_85
    move-exception p1

    goto :goto_8b

    .line 586
    :goto_87
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_8e

    .line 584
    :goto_8b
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 588
    :goto_8e
    monitor-exit v1

    return v4

    .line 589
    :goto_90
    monitor-exit v1
    :try_end_91
    .catchall {:try_start_81 .. :try_end_91} :catchall_10

    throw p0
.end method

.method public flush()Z
    .registers 5

    .line 621
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 622
    :try_start_3
    const-string v1, "flush"

    .line 623
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 624
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 627
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->flush()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 628
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_20

    .line 632
    :goto_1c
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 630
    :goto_20
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 634
    :goto_23
    monitor-exit v0

    return v3

    .line 635
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method protected getCachedServiceVersion()I
    .registers 3

    .line 2863
    iget v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mServiceVersion:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_19

    .line 2864
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->SUPPLICANT_HAL_AIDL_SERVICE_VERSION:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mServiceVersion:I

    .line 2867
    :cond_19
    iget p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mServiceVersion:I

    return p0
.end method

.method public getClientList(I)Ljava/lang/String;
    .registers 8

    .line 2669
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2670
    :try_start_3
    const-string v1, "getClientList"

    .line 2671
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2672
    monitor-exit v0

    return-object v3

    :catchall_e
    move-exception p0

    goto :goto_56

    .line 2674
    :cond_10
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getNetwork(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;

    move-result-object p1

    if-nez p1, :cond_1f

    .line 2676
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Invalid network id "

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2677
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_e

    return-object v3

    .line 2680
    :cond_1f
    :try_start_1f
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;->getClientList()[Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;

    move-result-object p1

    .line 2681
    array-length v2, p1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    .line 2682
    :goto_27
    array-length v5, p1
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_28} :catch_43
    .catch Landroid/os/ServiceSpecificException; {:try_start_1f .. :try_end_28} :catch_41
    .catchall {:try_start_1f .. :try_end_28} :catchall_e

    if-ge v4, v5, :cond_45

    .line 2684
    :try_start_2a
    aget-object v5, p1, v4

    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;->data:[B

    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_34} :catch_37
    .catchall {:try_start_2a .. :try_end_34} :catchall_e

    add-int/lit8 v4, v4, 0x1

    goto :goto_27

    :catch_37
    move-exception p1

    .line 2686
    :try_start_38
    const-string v2, "SupplicantP2pIfaceHalAidlImpl"

    const-string v4, "Invalid MAC address received "

    invoke-static {v2, v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3f
    .catch Landroid/os/RemoteException; {:try_start_38 .. :try_end_3f} :catch_43
    .catch Landroid/os/ServiceSpecificException; {:try_start_38 .. :try_end_3f} :catch_41
    .catchall {:try_start_38 .. :try_end_3f} :catchall_e

    .line 2687
    :try_start_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_e

    return-object v3

    :catch_41
    move-exception p1

    goto :goto_4d

    :catch_43
    move-exception p1

    goto :goto_51

    .line 2690
    :cond_45
    :try_start_45
    const-string p1, " "

    invoke-static {p1, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_45 .. :try_end_4b} :catch_43
    .catch Landroid/os/ServiceSpecificException; {:try_start_45 .. :try_end_4b} :catch_41
    .catchall {:try_start_45 .. :try_end_4b} :catchall_e

    :try_start_4b
    monitor-exit v0

    return-object p0

    .line 2694
    :goto_4d
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_54

    .line 2692
    :goto_51
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2696
    :goto_54
    monitor-exit v0

    return-object v3

    .line 2698
    :goto_56
    monitor-exit v0
    :try_end_57
    .catchall {:try_start_4b .. :try_end_57} :catchall_e

    throw p0
.end method

.method protected abstract getCurrentServiceBinderMockable()Landroid/os/IBinder;
.end method

.method public getDeviceAddress()Ljava/lang/String;
    .registers 5

    .line 1256
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1257
    :try_start_3
    const-string v1, "getDeviceAddress"

    .line 1258
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 1259
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v3

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 1262
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->getDeviceAddress()[B

    move-result-object v2

    .line 1263
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return-object p0

    :catch_1c
    move-exception p0

    goto :goto_22

    :catch_1e
    move-exception v2

    goto :goto_2a

    :catch_20
    move-exception v2

    goto :goto_2e

    .line 1269
    :goto_22
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v2, "Received invalid MAC address"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_31

    .line 1267
    :goto_2a
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_31

    .line 1265
    :goto_2e
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1271
    :goto_31
    monitor-exit v0

    return-object v3

    .line 1272
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_1a .. :try_end_34} :catchall_e

    throw p0
.end method

.method public getDirInfo()Landroid/net/wifi/p2p/WifiP2pDirInfo;
    .registers 8

    .line 3112
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3113
    :try_start_3
    const-string v1, "getDirInfo"

    .line 3114
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 3115
    monitor-exit v0

    return-object v3

    :catchall_e
    move-exception p0

    goto :goto_4b

    .line 3117
    :cond_10
    iget-boolean v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v2, :cond_1d

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v2

    const/4 v4, 0x4

    if-ge v2, v4, :cond_1d

    .line 3118
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_e

    return-object v3

    .line 3121
    :cond_1d
    :try_start_1d
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->getDirInfo()Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;

    move-result-object v2

    .line 3122
    new-instance v4, Landroid/net/wifi/p2p/WifiP2pDirInfo;

    iget-object v5, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;->deviceInterfaceMacAddress:[B

    invoke-static {v5}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v5

    iget-object v6, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;->nonce:[B

    iget-object v2, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;->dirTag:[B

    invoke-direct {v4, v5, v6, v2}, Landroid/net/wifi/p2p/WifiP2pDirInfo;-><init>(Landroid/net/MacAddress;[B[B)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_32} :catch_38
    .catch Landroid/os/ServiceSpecificException; {:try_start_1d .. :try_end_32} :catch_36
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_32} :catch_34
    .catchall {:try_start_1d .. :try_end_32} :catchall_e

    .line 3125
    :try_start_32
    monitor-exit v0

    return-object v4

    :catch_34
    move-exception p0

    goto :goto_3a

    :catch_36
    move-exception v2

    goto :goto_42

    :catch_38
    move-exception v2

    goto :goto_46

    .line 3131
    :goto_3a
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v2, "Could not decode MAC Address."

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_49

    .line 3129
    :goto_42
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_49

    .line 3127
    :goto_46
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3133
    :goto_49
    monitor-exit v0

    return-object v3

    .line 3134
    :goto_4b
    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_32 .. :try_end_4c} :catchall_e

    throw p0
.end method

.method public getGroupCapability(Ljava/lang/String;)I
    .registers 6

    .line 1571
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1572
    :try_start_3
    const-string v1, "getGroupCapability"

    .line 1573
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, -0x1

    if-nez v2, :cond_10

    .line 1574
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_3e

    :cond_10
    if-nez p1, :cond_1b

    .line 1577
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Cannot parse null peer mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1578
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_e

    return v3

    .line 1583
    :cond_1b
    :try_start_1b
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_1f} :catch_34
    .catchall {:try_start_1b .. :try_end_1f} :catchall_e

    .line 1590
    :try_start_1f
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->getGroupCapability([B)I

    move-result p0
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_25} :catch_29
    .catch Landroid/os/ServiceSpecificException; {:try_start_1f .. :try_end_25} :catch_27
    .catchall {:try_start_1f .. :try_end_25} :catchall_e

    :try_start_25
    monitor-exit v0

    return p0

    :catch_27
    move-exception p1

    goto :goto_2b

    :catch_29
    move-exception p1

    goto :goto_2f

    .line 1594
    :goto_2b
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_32

    .line 1592
    :goto_2f
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1596
    :goto_32
    monitor-exit v0

    return v3

    :catch_34
    move-exception p0

    .line 1585
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v1, "Could not parse mac address."

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1586
    monitor-exit v0

    return v3

    .line 1597
    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_25 .. :try_end_3f} :catchall_e

    throw p0
.end method

.method public getNfcHandoverRequest()Ljava/lang/String;
    .registers 5

    .line 2514
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2515
    :try_start_3
    const-string v1, "getNfcHandoverRequest"

    .line 2516
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2517
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v3

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2520
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->createNfcHandoverRequestMessage()[B

    move-result-object v2

    .line 2521
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return-object p0

    :catch_1c
    move-exception p0

    goto :goto_22

    :catch_1e
    move-exception v2

    goto :goto_2a

    :catch_20
    move-exception v2

    goto :goto_2e

    .line 2527
    :goto_22
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v2, "Invalid message received "

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_31

    .line 2525
    :goto_2a
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_31

    .line 2523
    :goto_2e
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2529
    :goto_31
    monitor-exit v0

    return-object v3

    .line 2530
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_1a .. :try_end_34} :catchall_e

    throw p0
.end method

.method public getNfcHandoverSelect()Ljava/lang/String;
    .registers 5

    .line 2539
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2540
    :try_start_3
    const-string v1, "getNfcHandoverSelect"

    .line 2541
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2542
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v3

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2545
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->createNfcHandoverSelectMessage()[B

    move-result-object v2

    .line 2546
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1a} :catch_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return-object p0

    :catch_1c
    move-exception p0

    goto :goto_22

    :catch_1e
    move-exception v2

    goto :goto_2a

    :catch_20
    move-exception v2

    goto :goto_2e

    .line 2552
    :goto_22
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v2, "Invalid message received "

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_31

    .line 2550
    :goto_2a
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_31

    .line 2548
    :goto_2e
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2554
    :goto_31
    monitor-exit v0

    return-object v3

    .line 2555
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_1a .. :try_end_34} :catchall_e

    throw p0
.end method

.method public getSsid(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 1283
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1284
    :try_start_3
    const-string v1, "getSsid"

    .line 1285
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 1286
    monitor-exit v0

    return-object v3

    :catchall_e
    move-exception p0

    goto :goto_58

    :cond_10
    if-nez p1, :cond_1b

    .line 1290
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Cannot parse null peer mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1291
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_e

    return-object v3

    .line 1295
    :cond_1b
    :try_start_1b
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_1f} :catch_4e
    .catchall {:try_start_1b .. :try_end_1f} :catchall_e

    .line 1302
    :try_start_1f
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->getSsid([B)[B

    move-result-object p1
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_25} :catch_3b
    .catch Landroid/os/ServiceSpecificException; {:try_start_1f .. :try_end_25} :catch_39
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f .. :try_end_25} :catch_37
    .catchall {:try_start_1f .. :try_end_25} :catchall_e

    if-nez p1, :cond_29

    .line 1304
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_e

    return-object v3

    .line 1308
    :cond_29
    :try_start_29
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object p1

    .line 1307
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->encodeSsid(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p1

    .line 1306
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_35} :catch_3b
    .catch Landroid/os/ServiceSpecificException; {:try_start_29 .. :try_end_35} :catch_39
    .catch Ljava/lang/IllegalArgumentException; {:try_start_29 .. :try_end_35} :catch_37
    .catchall {:try_start_29 .. :try_end_35} :catchall_e

    :try_start_35
    monitor-exit v0

    return-object p0

    :catch_37
    move-exception p0

    goto :goto_3d

    :catch_39
    move-exception p1

    goto :goto_45

    :catch_3b
    move-exception p1

    goto :goto_49

    .line 1314
    :goto_3d
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v1, "Unable to parse SSID: "

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4c

    .line 1312
    :goto_45
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_4c

    .line 1310
    :goto_49
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1316
    :goto_4c
    monitor-exit v0

    return-object v3

    :catch_4e
    move-exception p0

    .line 1297
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v1, "Could not parse mac address."

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1298
    monitor-exit v0

    return-object v3

    .line 1317
    :goto_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_35 .. :try_end_59} :catchall_e

    throw p0
.end method

.method protected getSupplicantMockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;
    .registers 6

    .line 324
    const-string v0, "Unable to get ISupplicant service, "

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter p0

    const/4 v1, 0x0

    .line 326
    :try_start_6
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 327
    sget-object v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->HAL_INSTANCE_NAME:Ljava/lang/String;

    .line 328
    invoke-static {v2}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 327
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

    .line 330
    :cond_1c
    monitor-exit p0

    return-object v1

    .line 333
    :goto_1e
    const-string v3, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    monitor-exit p0

    return-object v1

    .line 336
    :goto_31
    monitor-exit p0
    :try_end_32
    .catchall {:try_start_16 .. :try_end_32} :catchall_18

    throw v0
.end method

.method public getSupportedFeatures()J
    .registers 12

    .line 2876
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2877
    :try_start_3
    const-string v1, "getSupportedFeatures"

    .line 2879
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const-wide/16 v3, 0x0

    if-nez v2, :cond_11

    .line 2880
    monitor-exit v0

    return-wide v3

    :catchall_f
    move-exception p0

    goto :goto_5e

    .line 2882
    :cond_11
    iget-boolean v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v2, :cond_1e

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v2

    const/4 v5, 0x4

    if-ge v2, v5, :cond_1e

    .line 2883
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_f

    return-wide v3

    .line 2887
    :cond_1e
    :try_start_1e
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->getFeatureSet()J

    move-result-wide v5
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_24} :catch_51
    .catch Landroid/os/ServiceSpecificException; {:try_start_1e .. :try_end_24} :catch_4f
    .catchall {:try_start_1e .. :try_end_24} :catchall_f

    const-wide/16 v7, 0x1

    and-long/2addr v7, v5

    cmp-long v2, v7, v3

    if-eqz v2, :cond_3b

    const-wide/16 v7, 0x10

    .line 2890
    :try_start_2d
    const-string v2, "SupplicantP2pIfaceHalAidlImpl"

    const-string v9, "WIFI_DIRECT_R2 supported "

    invoke-static {v2, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_34} :catch_38
    .catch Landroid/os/ServiceSpecificException; {:try_start_2d .. :try_end_34} :catch_35
    .catchall {:try_start_2d .. :try_end_34} :catchall_f

    goto :goto_3c

    :catch_35
    move-exception v2

    move-wide v3, v7

    goto :goto_53

    :catch_38
    move-exception v2

    move-wide v3, v7

    goto :goto_58

    :cond_3b
    move-wide v7, v3

    :goto_3c
    const-wide/16 v9, 0x2

    and-long/2addr v5, v9

    cmp-long v2, v5, v3

    if-eqz v2, :cond_5c

    const-wide/16 v2, 0x20

    or-long v3, v7, v2

    .line 2895
    :try_start_47
    const-string v2, "SupplicantP2pIfaceHalAidlImpl"

    const-string v5, "PCC_MODE_ALLOW_LEGACY_AND_R2_CONNECTION supported "

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4e
    .catch Landroid/os/RemoteException; {:try_start_47 .. :try_end_4e} :catch_51
    .catch Landroid/os/ServiceSpecificException; {:try_start_47 .. :try_end_4e} :catch_4f
    .catchall {:try_start_47 .. :try_end_4e} :catchall_f

    goto :goto_56

    :catch_4f
    move-exception v2

    goto :goto_53

    :catch_51
    move-exception v2

    goto :goto_58

    .line 2900
    :goto_53
    :try_start_53
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    :goto_56
    move-wide v7, v3

    goto :goto_5c

    .line 2898
    :goto_58
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    goto :goto_56

    .line 2902
    :cond_5c
    :goto_5c
    monitor-exit v0

    return-wide v7

    .line 2903
    :goto_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_53 .. :try_end_5f} :catchall_f

    throw p0
.end method

.method public groupAdd(IZZ)Z
    .registers 9

    .line 1394
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1395
    :try_start_3
    const-string v1, "groupAdd"

    .line 1396
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 1397
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_37

    .line 1399
    :cond_10
    iget-boolean v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v2, :cond_31

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v2
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_e

    const/4 v4, 0x4

    if-lt v2, v4, :cond_1c

    goto :goto_31

    .line 1403
    :cond_1c
    :try_start_1c
    iget-object p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p3, p2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->addGroup(ZI)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_21} :catch_26
    .catch Landroid/os/ServiceSpecificException; {:try_start_1c .. :try_end_21} :catch_24
    .catchall {:try_start_1c .. :try_end_21} :catchall_e

    const/4 p0, 0x1

    .line 1404
    :try_start_22
    monitor-exit v0

    return p0

    :catch_24
    move-exception p1

    goto :goto_28

    :catch_26
    move-exception p1

    goto :goto_2c

    .line 1408
    :goto_28
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2f

    .line 1406
    :goto_2c
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1410
    :goto_2f
    monitor-exit v0

    return v3

    .line 1400
    :cond_31
    :goto_31
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->createGroupOwner(IZZ)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1411
    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_22 .. :try_end_38} :catchall_e

    throw p0
.end method

.method public groupAdd(Ljava/lang/String;Ljava/lang/String;IZILjava/lang/String;Z)Z
    .registers 25

    move-object/from16 v1, p0

    .line 1451
    const-string v0, "\""

    iget-object v9, v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v9

    .line 1452
    :try_start_7
    const-string v2, "groupAdd"

    .line 1453
    invoke-direct {v1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_15

    .line 1454
    monitor-exit v9
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_12

    return v4

    :catchall_12
    move-exception v0

    goto/16 :goto_83

    .line 1459
    :cond_15
    :try_start_15
    invoke-static/range {p6 .. p6}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v15
    :try_end_19
    .catch Ljava/lang/IllegalArgumentException; {:try_start_15 .. :try_end_19} :catch_79
    .catchall {:try_start_15 .. :try_end_19} :catchall_12

    .line 1467
    :try_start_19
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\""

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1468
    invoke-static {v0}, Lcom/android/server/wifi/util/NativeUtil;->decodeSsid(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 1467
    invoke-static {v0}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v11
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_34} :catch_6f
    .catchall {:try_start_19 .. :try_end_34} :catchall_12

    .line 1474
    :try_start_34
    iget-boolean v0, v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v0, :cond_3f

    invoke-virtual {v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v0
    :try_end_3c
    .catchall {:try_start_34 .. :try_end_3c} :catchall_12

    const/4 v3, 0x4

    if-lt v0, v3, :cond_4c

    :cond_3f
    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v8, p7

    move-object v2, v11

    move-object v7, v15

    goto :goto_69

    .line 1480
    :cond_4c
    :try_start_4c
    iget-object v10, v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    move-object/from16 v12, p2

    move/from16 v13, p4

    move/from16 v14, p5

    move/from16 v16, p7

    invoke-interface/range {v10 .. v16}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->addGroupWithConfig([BLjava/lang/String;ZI[BZ)V
    :try_end_59
    .catch Landroid/os/RemoteException; {:try_start_4c .. :try_end_59} :catch_5e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4c .. :try_end_59} :catch_5c
    .catchall {:try_start_4c .. :try_end_59} :catchall_12

    const/4 v0, 0x1

    .line 1482
    :try_start_5a
    monitor-exit v9

    return v0

    :catch_5c
    move-exception v0

    goto :goto_60

    :catch_5e
    move-exception v0

    goto :goto_64

    .line 1486
    :goto_60
    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_67

    .line 1484
    :goto_64
    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1488
    :goto_67
    monitor-exit v9

    return v4

    .line 1475
    :goto_69
    invoke-direct/range {v1 .. v8}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->addGroupWithConfigurationParams([BLjava/lang/String;IZI[BZ)Z

    move-result v0

    monitor-exit v9

    return v0

    :catch_6f
    move-exception v0

    .line 1470
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v2, "Could not parse ssid."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1471
    monitor-exit v9

    return v4

    :catch_79
    move-exception v0

    .line 1461
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v2, "Could not parse mac address."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1462
    monitor-exit v9

    return v4

    .line 1489
    :goto_83
    monitor-exit v9
    :try_end_84
    .catchall {:try_start_5a .. :try_end_84} :catchall_12

    throw v0
.end method

.method public groupRemove(Ljava/lang/String;)Z
    .registers 6

    .line 1542
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1543
    :try_start_3
    const-string v1, "groupRemove"

    .line 1544
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 1545
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 1547
    :cond_10
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 1548
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    return v3

    .line 1551
    :cond_18
    :try_start_18
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->removeGroup(Ljava/lang/String;)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_1d} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_18 .. :try_end_1d} :catch_20
    .catchall {:try_start_18 .. :try_end_1d} :catchall_e

    const/4 p0, 0x1

    .line 1552
    :try_start_1e
    monitor-exit v0

    return p0

    :catch_20
    move-exception p1

    goto :goto_24

    :catch_22
    move-exception p1

    goto :goto_28

    .line 1556
    :goto_24
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 1554
    :goto_28
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1558
    :goto_2b
    monitor-exit v0

    return v3

    .line 1559
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1e .. :try_end_2e} :catchall_e

    throw p0
.end method

.method protected handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 6

    .line 369
    const-string v0, "ISupplicantP2pIface."

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 370
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->supplicantServiceDiedHandler()V

    .line 371
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 373
    monitor-exit v1

    return-void

    :catchall_20
    move-exception p0

    monitor-exit v1
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_20

    throw p0
.end method

.method protected handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V
    .registers 6

    .line 377
    const-string v0, "ISupplicantP2pIface."

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 378
    :try_start_5
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with service specific exception: "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 380
    monitor-exit p0

    return-void

    :catchall_1d
    move-exception p1

    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_5 .. :try_end_1f} :catchall_1d

    throw p1
.end method

.method public initiatorReportNfcHandover(Ljava/lang/String;)Z
    .registers 8

    .line 2564
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2565
    :try_start_5
    const-string v2, "initiatorReportNfcHandover"

    .line 2566
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_12

    .line 2567
    monitor-exit v1

    return v4

    :catchall_10
    move-exception p0

    goto :goto_3b

    :cond_12
    if-nez p1, :cond_16

    .line 2570
    monitor-exit v1
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_10

    return v4

    .line 2573
    :cond_16
    :try_start_16
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    .line 2574
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v5

    .line 2573
    invoke-interface {v3, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->reportNfcHandoverInitiation([B)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1f} :catch_26
    .catch Landroid/os/ServiceSpecificException; {:try_start_16 .. :try_end_1f} :catch_24
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_1f} :catch_22
    .catchall {:try_start_16 .. :try_end_1f} :catchall_10

    const/4 p0, 0x1

    .line 2575
    :try_start_20
    monitor-exit v1

    return p0

    :catch_22
    move-exception p0

    goto :goto_28

    :catch_24
    move-exception p1

    goto :goto_32

    :catch_26
    move-exception p1

    goto :goto_36

    .line 2581
    :goto_28
    const-string v2, "SupplicantP2pIfaceHalAidlImpl"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_39

    .line 2579
    :goto_32
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_39

    .line 2577
    :goto_36
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2583
    :goto_39
    monitor-exit v1

    return v4

    .line 2584
    :goto_3b
    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_20 .. :try_end_3c} :catchall_10

    throw p0
.end method

.method public invite(Landroid/net/wifi/p2p/WifiP2pGroup;Ljava/lang/String;)Z
    .registers 8

    .line 1158
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1159
    :try_start_3
    const-string v1, "invite"

    .line 1160
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_11

    .line 1161
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto/16 :goto_86

    .line 1163
    :cond_11
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 1164
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Peer mac address is empty."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1165
    monitor-exit v0

    return v3

    :cond_20
    if-nez p1, :cond_2b

    .line 1168
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Cannot invite to null group."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1169
    monitor-exit v0

    return v3

    .line 1171
    :cond_2b
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v2

    if-nez v2, :cond_3a

    .line 1172
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Cannot invite to group with null owner."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1173
    monitor-exit v0

    return v3

    .line 1175
    :cond_3a
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v2

    iget-object v2, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    if-nez v2, :cond_4b

    .line 1176
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Group owner has no mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1177
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_3 .. :try_end_4a} :catchall_e

    return v3

    .line 1182
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getOwner()Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v2

    iget-object v2, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2
    :try_end_55
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4b .. :try_end_55} :catch_7c
    .catchall {:try_start_4b .. :try_end_55} :catchall_e

    .line 1190
    :try_start_55
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p2
    :try_end_59
    .catch Ljava/lang/IllegalArgumentException; {:try_start_55 .. :try_end_59} :catch_72
    .catchall {:try_start_55 .. :try_end_59} :catchall_e

    .line 1197
    :try_start_59
    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    .line 1198
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getInterface()Ljava/lang/String;

    move-result-object p1

    .line 1197
    invoke-interface {v4, p1, v2, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->invite(Ljava/lang/String;[B[B)V
    :try_end_62
    .catch Landroid/os/RemoteException; {:try_start_59 .. :try_end_62} :catch_67
    .catch Landroid/os/ServiceSpecificException; {:try_start_59 .. :try_end_62} :catch_65
    .catchall {:try_start_59 .. :try_end_62} :catchall_e

    const/4 p0, 0x1

    .line 1199
    :try_start_63
    monitor-exit v0

    return p0

    :catch_65
    move-exception p1

    goto :goto_69

    :catch_67
    move-exception p1

    goto :goto_6d

    .line 1203
    :goto_69
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_70

    .line 1201
    :goto_6d
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1205
    :goto_70
    monitor-exit v0

    return v3

    :catch_72
    move-exception p0

    .line 1192
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string p2, "Peer mac address parse error."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1193
    monitor-exit v0

    return v3

    :catch_7c
    move-exception p0

    .line 1184
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string p2, "Group owner mac address parse error."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1185
    monitor-exit v0

    return v3

    .line 1206
    :goto_86
    monitor-exit v0
    :try_end_87
    .catchall {:try_start_63 .. :try_end_87} :catchall_e

    throw p0
.end method

.method public loadGroups(Landroid/net/wifi/p2p/WifiP2pGroupList;)Z
    .registers 14

    .line 2319
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2320
    :try_start_3
    const-string v1, "loadGroups"

    .line 2321
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_11

    .line 2322
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto/16 :goto_d7

    .line 2324
    :cond_11
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->listNetworks()[I

    move-result-object v2

    if-eqz v2, :cond_d5

    .line 2325
    array-length v4, v2

    if-nez v4, :cond_1c

    goto/16 :goto_d5

    .line 2328
    :cond_1c
    array-length v4, v2

    move v5, v3

    :goto_1e
    const/4 v6, 0x1

    if-ge v5, v4, :cond_d3

    aget v7, v2, v5

    .line 2329
    invoke-direct {p0, v7}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getNetwork(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;

    move-result-object v8

    if-nez v8, :cond_41

    .line 2331
    const-string v6, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Failed to retrieve network object for "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3f
    .catchall {:try_start_3 .. :try_end_3f} :catchall_e

    goto/16 :goto_cf

    .line 2338
    :cond_41
    :try_start_41
    invoke-interface {v8}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;->isCurrent()Z

    move-result v9
    :try_end_45
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_45} :catch_4c
    .catch Landroid/os/ServiceSpecificException; {:try_start_41 .. :try_end_45} :catch_47
    .catchall {:try_start_41 .. :try_end_45} :catchall_e

    move v10, v6

    goto :goto_52

    :catch_47
    move-exception v9

    .line 2343
    :try_start_48
    invoke-virtual {p0, v9, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_50

    :catch_4c
    move-exception v9

    .line 2341
    invoke-virtual {p0, v9, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_50
    move v9, v3

    move v10, v9

    :goto_52
    if-eqz v10, :cond_c8

    if-eqz v9, :cond_58

    goto/16 :goto_c8

    .line 2353
    :cond_58
    new-instance v9, Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-direct {v9}, Landroid/net/wifi/p2p/WifiP2pGroup;-><init>()V

    .line 2354
    invoke-virtual {v9, v7}, Landroid/net/wifi/p2p/WifiP2pGroup;->setNetworkId(I)V
    :try_end_60
    .catchall {:try_start_48 .. :try_end_60} :catchall_e

    const/4 v7, 0x0

    .line 2360
    :try_start_61
    invoke-interface {v8}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;->getSsid()[B

    move-result-object v10
    :try_end_65
    .catch Landroid/os/RemoteException; {:try_start_61 .. :try_end_65} :catch_6c
    .catch Landroid/os/ServiceSpecificException; {:try_start_61 .. :try_end_65} :catch_67
    .catchall {:try_start_61 .. :try_end_65} :catchall_e

    move v11, v6

    goto :goto_72

    :catch_67
    move-exception v10

    .line 2365
    :try_start_68
    invoke-virtual {p0, v10, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_70

    :catch_6c
    move-exception v10

    .line 2363
    invoke-virtual {p0, v10, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_70
    move v11, v3

    move-object v10, v7

    :goto_72
    if-eqz v11, :cond_89

    .line 2367
    invoke-static {v10}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([B)Z

    move-result v11

    if-nez v11, :cond_89

    .line 2370
    invoke-static {v10}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v10

    .line 2369
    invoke-static {v10}, Lcom/android/server/wifi/util/NativeUtil;->encodeSsid(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v10

    .line 2368
    invoke-static {v10}, Lcom/android/server/wifi/util/NativeUtil;->removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/net/wifi/p2p/WifiP2pGroup;->setNetworkName(Ljava/lang/String;)V
    :try_end_89
    .catchall {:try_start_68 .. :try_end_89} :catchall_e

    .line 2376
    :cond_89
    :try_start_89
    invoke-interface {v8}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;->getBssid()[B

    move-result-object v7
    :try_end_8d
    .catch Landroid/os/RemoteException; {:try_start_89 .. :try_end_8d} :catch_94
    .catch Landroid/os/ServiceSpecificException; {:try_start_89 .. :try_end_8d} :catch_8f
    .catchall {:try_start_89 .. :try_end_8d} :catchall_e

    move v10, v6

    goto :goto_99

    :catch_8f
    move-exception v10

    .line 2381
    :try_start_90
    invoke-virtual {p0, v10, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_98

    :catch_94
    move-exception v10

    .line 2379
    invoke-virtual {p0, v10, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_98
    move v10, v3

    :goto_99
    if-eqz v10, :cond_af

    .line 2383
    invoke-static {v7}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([B)Z

    move-result v10

    if-nez v10, :cond_af

    .line 2384
    new-instance v10, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {v10}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 2385
    invoke-static {v7}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v10, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 2386
    invoke-virtual {v9, v10}, Landroid/net/wifi/p2p/WifiP2pGroup;->setOwner(Landroid/net/wifi/p2p/WifiP2pDevice;)V
    :try_end_af
    .catchall {:try_start_90 .. :try_end_af} :catchall_e

    .line 2392
    :cond_af
    :try_start_af
    invoke-interface {v8}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;->isGroupOwner()Z

    move-result v7
    :try_end_b3
    .catch Landroid/os/RemoteException; {:try_start_af .. :try_end_b3} :catch_b9
    .catch Landroid/os/ServiceSpecificException; {:try_start_af .. :try_end_b3} :catch_b4
    .catchall {:try_start_af .. :try_end_b3} :catchall_e

    goto :goto_bf

    :catch_b4
    move-exception v6

    .line 2397
    :try_start_b5
    invoke-virtual {p0, v6, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_bd

    :catch_b9
    move-exception v6

    .line 2395
    invoke-virtual {p0, v6, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_bd
    move v6, v3

    move v7, v6

    :goto_bf
    if-eqz v6, :cond_c4

    .line 2400
    invoke-virtual {v9, v7}, Landroid/net/wifi/p2p/WifiP2pGroup;->setIsGroupOwner(Z)V

    .line 2402
    :cond_c4
    invoke-virtual {p1, v9}, Landroid/net/wifi/p2p/WifiP2pGroupList;->add(Landroid/net/wifi/p2p/WifiP2pGroup;)V

    goto :goto_cf

    .line 2349
    :cond_c8
    :goto_c8
    const-string v6, "SupplicantP2pIfaceHalAidlImpl"

    const-string v7, "Skipping current network"

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_cf
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1e

    .line 2404
    :cond_d3
    monitor-exit v0

    return v6

    .line 2326
    :cond_d5
    :goto_d5
    monitor-exit v0

    return v3

    .line 2404
    :goto_d7
    monitor-exit v0
    :try_end_d8
    .catchall {:try_start_b5 .. :try_end_d8} :catchall_e

    throw p0
.end method

.method public provisionDiscovery(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 10

    .line 1030
    const-string v0, "Unrecognized WPS configuration method: "

    const-string v1, "Unrecognized pairing bootstrapping method: "

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1031
    :try_start_7
    const-string v3, "provisionDiscovery"

    .line 1034
    const-string v4, "provisionDiscovery"

    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_17

    .line 1035
    monitor-exit v2

    return v5

    :catchall_14
    move-exception p0

    goto/16 :goto_cd

    :cond_17
    if-nez p1, :cond_1b

    .line 1038
    monitor-exit v2

    return v5

    .line 1041
    :cond_1b
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v4

    const/4 v6, 0x1

    const/4 v7, -0x1

    if-eqz v4, :cond_5f

    .line 1042
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object v4

    if-eqz v4, :cond_5f

    .line 1044
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingMethod()I

    move-result v0

    .line 1043
    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->convertPairingBootstrappingMethodToAidl(I)I

    move-result v0

    if-ne v0, v7, :cond_52

    .line 1046
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1047
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPairingBootstrappingConfig()Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;

    move-result-object p1

    .line 1048
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pPairingBootstrappingConfig;->getPairingBootstrappingMethod()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1046
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1049
    monitor-exit v2

    return v5

    :cond_52
    const/16 v1, 0x20

    if-ne v0, v1, :cond_8c

    .line 1053
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Provisioning phase is not required for Bootstrapping method out of band! Fail"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1055
    monitor-exit v2

    return v5

    .line 1059
    :cond_5f
    iget-object v1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget v1, v1, Landroid/net/wifi/WpsInfo;->setup:I

    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->wpsInfoToConfigMethod(I)I

    move-result v1

    if-ne v1, v7, :cond_80

    .line 1061
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget p1, p1, Landroid/net/wifi/WpsInfo;->setup:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1062
    monitor-exit v2

    return v5

    :cond_80
    const/4 v7, 0x2

    if-ne v1, v6, :cond_85

    :goto_83
    move v0, v5

    goto :goto_8c

    :cond_85
    if-ne v1, v7, :cond_8a

    move v0, v5

    move v7, v6

    goto :goto_8c

    :cond_8a
    move v7, v1

    goto :goto_83

    .line 1073
    :cond_8c
    :goto_8c
    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    if-nez p1, :cond_99

    .line 1074
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Cannot parse null mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1075
    monitor-exit v2
    :try_end_98
    .catchall {:try_start_7 .. :try_end_98} :catchall_14

    return v5

    .line 1079
    :cond_99
    :try_start_99
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_9d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_99 .. :try_end_9d} :catch_c3
    .catchall {:try_start_99 .. :try_end_9d} :catchall_14

    .line 1085
    :try_start_9d
    iget-boolean v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v1, :cond_bd

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v1
    :try_end_a5
    .catchall {:try_start_9d .. :try_end_a5} :catchall_14

    const/4 v4, 0x4

    if-lt v1, v4, :cond_a9

    goto :goto_bd

    .line 1091
    :cond_a9
    :try_start_a9
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v0, p1, v7}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->provisionDiscovery([BI)V
    :try_end_ae
    .catch Landroid/os/RemoteException; {:try_start_a9 .. :try_end_ae} :catch_b2
    .catch Landroid/os/ServiceSpecificException; {:try_start_a9 .. :try_end_ae} :catch_b0
    .catchall {:try_start_a9 .. :try_end_ae} :catchall_14

    .line 1092
    :try_start_ae
    monitor-exit v2

    return v6

    :catch_b0
    move-exception p1

    goto :goto_b4

    :catch_b2
    move-exception p1

    goto :goto_b8

    .line 1096
    :goto_b4
    invoke-virtual {p0, p1, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_bb

    .line 1094
    :goto_b8
    invoke-virtual {p0, p1, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1098
    :goto_bb
    monitor-exit v2

    return v5

    .line 1086
    :cond_bd
    :goto_bd
    invoke-direct {p0, p1, v7, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->provisionDiscoveryWithParams([BII)Z

    move-result p0

    monitor-exit v2

    return p0

    :catch_c3
    move-exception p0

    .line 1081
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v0, "Could not parse peer mac address."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1082
    monitor-exit v2

    return v5

    .line 1099
    :goto_cd
    monitor-exit v2
    :try_end_ce
    .catchall {:try_start_ae .. :try_end_ce} :catchall_14

    throw p0
.end method

.method public registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;)Z
    .registers 6

    .line 433
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 434
    :try_start_3
    const-string v1, "registerCallback"

    .line 435
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 436
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 439
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 440
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_20

    .line 444
    :goto_1c
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 442
    :goto_20
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 446
    :goto_23
    monitor-exit v0

    return v3

    .line 447
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public registerDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)Z
    .registers 5

    .line 3264
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3265
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    if-eqz v1, :cond_11

    .line 3266
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v2, "Death handler already present"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_16

    .line 3268
    :cond_11
    :goto_11
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    const/4 p0, 0x1

    .line 3269
    monitor-exit v0

    return p0

    .line 3270
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_f

    throw p0
.end method

.method public reinvoke(ILjava/lang/String;I)Z
    .registers 9

    .line 1349
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1350
    :try_start_3
    const-string v1, "reinvoke"

    .line 1351
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 1352
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_53

    .line 1354
    :cond_10
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    if-nez v2, :cond_51

    if-gez p1, :cond_1b

    if-gez p3, :cond_1b

    goto :goto_51

    .line 1359
    :cond_1b
    :try_start_1b
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p2
    :try_end_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_1f} :catch_47
    .catchall {:try_start_1b .. :try_end_1f} :catchall_e

    .line 1366
    :try_start_1f
    iget-boolean v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v2, :cond_2a

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v2

    const/4 v4, 0x4

    if-lt v2, v4, :cond_32

    :cond_2a
    if-ltz p3, :cond_32

    .line 1367
    invoke-direct {p0, p2, p1, p3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->reinvokePersistentGroupWithParams([BII)Z

    move-result p0

    monitor-exit v0
    :try_end_31
    .catchall {:try_start_1f .. :try_end_31} :catchall_e

    return p0

    .line 1371
    :cond_32
    :try_start_32
    iget-object p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p3, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->reinvoke(I[B)V
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_37} :catch_3c
    .catch Landroid/os/ServiceSpecificException; {:try_start_32 .. :try_end_37} :catch_3a
    .catchall {:try_start_32 .. :try_end_37} :catchall_e

    const/4 p0, 0x1

    .line 1372
    :try_start_38
    monitor-exit v0

    return p0

    :catch_3a
    move-exception p1

    goto :goto_3e

    :catch_3c
    move-exception p1

    goto :goto_42

    .line 1376
    :goto_3e
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_45

    .line 1374
    :goto_42
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1378
    :goto_45
    monitor-exit v0

    return v3

    :catch_47
    move-exception p0

    .line 1361
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string p2, "Could not parse mac address."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1362
    monitor-exit v0

    return v3

    .line 1355
    :cond_51
    :goto_51
    monitor-exit v0

    return v3

    .line 1379
    :goto_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_38 .. :try_end_54} :catchall_e

    throw p0
.end method

.method public reject(Ljava/lang/String;)Z
    .registers 6

    .line 1220
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1221
    :try_start_3
    const-string v1, "reject"

    .line 1222
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 1223
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_3e

    :cond_10
    if-nez p1, :cond_1b

    .line 1227
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Rejected peer\'s mac address is null."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1228
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_e

    return v3

    .line 1232
    :cond_1b
    :try_start_1b
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_1f} :catch_34
    .catchall {:try_start_1b .. :try_end_1f} :catchall_e

    .line 1239
    :try_start_1f
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->reject([B)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_24} :catch_29
    .catch Landroid/os/ServiceSpecificException; {:try_start_1f .. :try_end_24} :catch_27
    .catchall {:try_start_1f .. :try_end_24} :catchall_e

    const/4 p0, 0x1

    .line 1240
    :try_start_25
    monitor-exit v0

    return p0

    :catch_27
    move-exception p1

    goto :goto_2b

    :catch_29
    move-exception p1

    goto :goto_2f

    .line 1244
    :goto_2b
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_32

    .line 1242
    :goto_2f
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1246
    :goto_32
    monitor-exit v0

    return v3

    :catch_34
    move-exception p0

    .line 1234
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v1, "Could not parse peer mac address."

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1235
    monitor-exit v0

    return v3

    .line 1247
    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_25 .. :try_end_3f} :catchall_e

    throw p0
.end method

.method public removeClient(Ljava/lang/String;Z)Z
    .registers 7

    .line 2795
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2796
    :try_start_3
    const-string v1, "removeClient"

    const/4 v2, 0x0

    if-nez p1, :cond_13

    .line 2799
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Cannot parse null peer mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2800
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_11

    return v2

    :catchall_11
    move-exception p0

    goto :goto_3e

    .line 2805
    :cond_13
    :try_start_13
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_17
    .catch Ljava/lang/IllegalArgumentException; {:try_start_13 .. :try_end_17} :catch_34
    .catchall {:try_start_13 .. :try_end_17} :catchall_11

    .line 2812
    :try_start_17
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1f

    .line 2813
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_17 .. :try_end_1e} :catchall_11

    return v2

    .line 2816
    :cond_1f
    :try_start_1f
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v3, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->removeClient([BZ)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_24} :catch_29
    .catch Landroid/os/ServiceSpecificException; {:try_start_1f .. :try_end_24} :catch_27
    .catchall {:try_start_1f .. :try_end_24} :catchall_11

    const/4 p0, 0x1

    .line 2817
    :try_start_25
    monitor-exit v0

    return p0

    :catch_27
    move-exception p1

    goto :goto_2b

    :catch_29
    move-exception p1

    goto :goto_2f

    .line 2821
    :goto_2b
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_32

    .line 2819
    :goto_2f
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2823
    :goto_32
    monitor-exit v0

    return v2

    :catch_34
    move-exception p0

    .line 2807
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string p2, "Peer mac address parse error."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2808
    monitor-exit v0

    return v2

    .line 2824
    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_25 .. :try_end_3f} :catchall_11

    throw p0
.end method

.method public removeNetwork(I)Z
    .registers 6

    .line 2250
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2251
    :try_start_3
    const-string v1, "removeNetwork"

    .line 2252
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2253
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2256
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->removeNetwork(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2257
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_20

    .line 2261
    :goto_1c
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 2259
    :goto_20
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2263
    :goto_23
    monitor-exit v0

    return v3

    .line 2264
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public requestServiceDiscovery(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 1923
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1924
    :try_start_3
    const-string v1, "requestServiceDiscovery"

    .line 1925
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 1926
    monitor-exit v0

    return-object v3

    :catchall_e
    move-exception p0

    goto :goto_5b

    :cond_10
    if-nez p1, :cond_1b

    .line 1930
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Cannot parse null peer mac address."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1931
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_e

    return-object v3

    .line 1936
    :cond_1b
    :try_start_1b
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_1f} :catch_51
    .catchall {:try_start_1b .. :try_end_1f} :catchall_e

    if-nez p2, :cond_2a

    .line 1943
    :try_start_21
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Cannot parse null service discovery query."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1944
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_21 .. :try_end_29} :catchall_e

    return-object v3

    .line 1948
    :cond_2a
    :try_start_2a
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object p2
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2e} :catch_47
    .catchall {:try_start_2a .. :try_end_2e} :catchall_e

    .line 1955
    :try_start_2e
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->requestServiceDiscovery([B[B)J

    move-result-wide p1

    .line 1956
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_38} :catch_3c
    .catch Landroid/os/ServiceSpecificException; {:try_start_2e .. :try_end_38} :catch_3a
    .catchall {:try_start_2e .. :try_end_38} :catchall_e

    :try_start_38
    monitor-exit v0

    return-object p0

    :catch_3a
    move-exception p1

    goto :goto_3e

    :catch_3c
    move-exception p1

    goto :goto_42

    .line 1960
    :goto_3e
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_45

    .line 1958
    :goto_42
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1962
    :goto_45
    monitor-exit v0

    return-object v3

    :catch_47
    move-exception p0

    .line 1950
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string p2, "Could not parse service query."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1951
    monitor-exit v0

    return-object v3

    :catch_51
    move-exception p0

    .line 1938
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string p2, "Could not process peer MAC address."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1939
    monitor-exit v0

    return-object v3

    .line 1963
    :goto_5b
    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_38 .. :try_end_5c} :catchall_e

    throw p0
.end method

.method public responderReportNfcHandover(Ljava/lang/String;)Z
    .registers 8

    .line 2593
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2594
    :try_start_5
    const-string v2, "responderReportNfcHandover"

    .line 2595
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_12

    .line 2596
    monitor-exit v1

    return v4

    :catchall_10
    move-exception p0

    goto :goto_3b

    :cond_12
    if-nez p1, :cond_16

    .line 2599
    monitor-exit v1
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_10

    return v4

    .line 2602
    :cond_16
    :try_start_16
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    .line 2603
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v5

    .line 2602
    invoke-interface {v3, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->reportNfcHandoverResponse([B)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1f} :catch_26
    .catch Landroid/os/ServiceSpecificException; {:try_start_16 .. :try_end_1f} :catch_24
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_1f} :catch_22
    .catchall {:try_start_16 .. :try_end_1f} :catchall_10

    const/4 p0, 0x1

    .line 2604
    :try_start_20
    monitor-exit v1

    return p0

    :catch_22
    move-exception p0

    goto :goto_28

    :catch_24
    move-exception p1

    goto :goto_32

    :catch_26
    move-exception p1

    goto :goto_36

    .line 2610
    :goto_28
    const-string v2, "SupplicantP2pIfaceHalAidlImpl"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_39

    .line 2608
    :goto_32
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_39

    .line 2606
    :goto_36
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2612
    :goto_39
    monitor-exit v1

    return v4

    .line 2613
    :goto_3b
    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_20 .. :try_end_3c} :catchall_10

    throw p0
.end method

.method public saveConfig()Z
    .registers 5

    .line 2707
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2708
    :try_start_3
    const-string v1, "saveConfig"

    .line 2709
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2710
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2713
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->saveConfig()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2714
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_20

    .line 2718
    :goto_1c
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 2716
    :goto_20
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2720
    :goto_23
    monitor-exit v0

    return v3

    .line 2721
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public serviceAdd(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z
    .registers 10

    .line 1779
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1780
    :try_start_3
    const-string v1, "serviceAdd"

    .line 1781
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_11

    .line 1782
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto/16 :goto_e8

    :cond_11
    if-nez p1, :cond_1c

    .line 1786
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Null service info passed."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1787
    monitor-exit v0

    return v3

    .line 1790
    :cond_1c
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;->getSupplicantQueryList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_24
    :goto_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_e6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_3c

    .line 1792
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Invalid service description (null)."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1793
    monitor-exit v0

    return v3

    .line 1796
    :cond_3c
    const-string v5, " "

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1797
    array-length v6, v5

    const/4 v7, 0x3

    if-ge v6, v7, :cond_5e

    .line 1798
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Service specification invalid: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1799
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_3 .. :try_end_5d} :catchall_e

    return v3

    .line 1803
    :cond_5e
    :try_start_5e
    const-string v6, "upnp"

    aget-object v7, v5, v3

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_66
    .catch Landroid/os/RemoteException; {:try_start_5e .. :try_end_66} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_5e .. :try_end_66} :catch_79
    .catchall {:try_start_5e .. :try_end_66} :catchall_e

    const/4 v7, 0x2

    if-eqz v6, :cond_96

    .line 1806
    :try_start_69
    aget-object v4, v5, v4

    const/16 v6, 0x10

    invoke-static {v4, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2
    :try_end_71
    .catch Ljava/lang/NumberFormatException; {:try_start_69 .. :try_end_71} :catch_7d
    .catch Landroid/os/RemoteException; {:try_start_69 .. :try_end_71} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_69 .. :try_end_71} :catch_79
    .catchall {:try_start_69 .. :try_end_71} :catchall_e

    .line 1811
    :try_start_71
    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    aget-object v5, v5, v7

    invoke-interface {v4, v2, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->addUpnpService(ILjava/lang/String;)V

    goto :goto_24

    :catch_79
    move-exception p1

    goto :goto_dc

    :catch_7b
    move-exception p1

    goto :goto_e1

    :catch_7d
    move-exception p1

    .line 1808
    const-string v4, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "UPnP Service specification invalid: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_94
    .catch Landroid/os/RemoteException; {:try_start_71 .. :try_end_94} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_71 .. :try_end_94} :catch_79
    .catchall {:try_start_71 .. :try_end_94} :catchall_e

    .line 1809
    :try_start_94
    monitor-exit v0
    :try_end_95
    .catchall {:try_start_94 .. :try_end_95} :catchall_e

    return v3

    .line 1812
    :cond_96
    :try_start_96
    const-string v2, "bonjour"

    aget-object v6, v5, v3

    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c2

    .line 1813
    aget-object v2, v5, v4

    if-eqz v2, :cond_24

    aget-object v4, v5, v7
    :try_end_a6
    .catch Landroid/os/RemoteException; {:try_start_96 .. :try_end_a6} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_96 .. :try_end_a6} :catch_79
    .catchall {:try_start_96 .. :try_end_a6} :catchall_e

    if-eqz v4, :cond_24

    .line 1817
    :try_start_a8
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 1818
    aget-object v4, v5, v7

    invoke-static {v4}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v4
    :try_end_b2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a8 .. :try_end_b2} :catch_b9
    .catch Landroid/os/RemoteException; {:try_start_a8 .. :try_end_b2} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_a8 .. :try_end_b2} :catch_79
    .catchall {:try_start_a8 .. :try_end_b2} :catchall_e

    .line 1823
    :try_start_b2
    iget-object v5, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v5, v2, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->addBonjourService([B[B)V

    goto/16 :goto_24

    .line 1820
    :catch_b9
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v2, "Invalid bonjour service description."

    invoke-static {p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c0
    .catch Landroid/os/RemoteException; {:try_start_b2 .. :try_end_c0} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_b2 .. :try_end_c0} :catch_79
    .catchall {:try_start_b2 .. :try_end_c0} :catchall_e

    .line 1821
    :try_start_c0
    monitor-exit v0
    :try_end_c1
    .catchall {:try_start_c0 .. :try_end_c1} :catchall_e

    return v3

    .line 1826
    :cond_c2
    :try_start_c2
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown / unsupported P2P service requested: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v5, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_da
    .catch Landroid/os/RemoteException; {:try_start_c2 .. :try_end_da} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_c2 .. :try_end_da} :catch_79
    .catchall {:try_start_c2 .. :try_end_da} :catchall_e

    .line 1827
    :try_start_da
    monitor-exit v0

    return v3

    .line 1833
    :goto_dc
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 1834
    monitor-exit v0

    return v3

    .line 1830
    :goto_e1
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1831
    monitor-exit v0

    return v3

    .line 1838
    :cond_e6
    monitor-exit v0

    return v4

    .line 1839
    :goto_e8
    monitor-exit v0
    :try_end_e9
    .catchall {:try_start_da .. :try_end_e9} :catchall_e

    throw p0
.end method

.method public serviceFlush()Z
    .registers 5

    .line 645
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 646
    :try_start_3
    const-string v1, "serviceFlush"

    .line 647
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 648
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 651
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->flushServices()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 652
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_20

    .line 656
    :goto_1c
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 654
    :goto_20
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 658
    :goto_23
    monitor-exit v0

    return v3

    .line 659
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public serviceRemove(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z
    .registers 10

    .line 1850
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1851
    :try_start_3
    const-string v1, "serviceRemove"

    .line 1852
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_11

    .line 1853
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto/16 :goto_de

    :cond_11
    if-nez p1, :cond_1c

    .line 1857
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Null service info passed."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1858
    monitor-exit v0

    return v3

    .line 1861
    :cond_1c
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;->getSupplicantQueryList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_24
    :goto_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_dc

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_3c

    .line 1863
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Invalid service description (null)."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1864
    monitor-exit v0

    return v3

    .line 1867
    :cond_3c
    const-string v5, " "

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1868
    array-length v6, v5

    const/4 v7, 0x3

    if-ge v6, v7, :cond_5e

    .line 1869
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Service specification invalid: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1870
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_3 .. :try_end_5d} :catchall_e

    return v3

    .line 1874
    :cond_5e
    :try_start_5e
    const-string v6, "upnp"

    aget-object v7, v5, v3

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_66
    .catch Landroid/os/RemoteException; {:try_start_5e .. :try_end_66} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_5e .. :try_end_66} :catch_79
    .catchall {:try_start_5e .. :try_end_66} :catchall_e

    if-eqz v6, :cond_96

    .line 1877
    :try_start_68
    aget-object v4, v5, v4

    const/16 v6, 0x10

    invoke-static {v4, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2
    :try_end_70
    .catch Ljava/lang/NumberFormatException; {:try_start_68 .. :try_end_70} :catch_7d
    .catch Landroid/os/RemoteException; {:try_start_68 .. :try_end_70} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_68 .. :try_end_70} :catch_79
    .catchall {:try_start_68 .. :try_end_70} :catchall_e

    .line 1882
    :try_start_70
    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    const/4 v6, 0x2

    aget-object v5, v5, v6

    invoke-interface {v4, v2, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->removeUpnpService(ILjava/lang/String;)V

    goto :goto_24

    :catch_79
    move-exception p1

    goto :goto_d2

    :catch_7b
    move-exception p1

    goto :goto_d7

    :catch_7d
    move-exception p1

    .line 1879
    const-string v4, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "UPnP Service specification invalid: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_94
    .catch Landroid/os/RemoteException; {:try_start_70 .. :try_end_94} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_70 .. :try_end_94} :catch_79
    .catchall {:try_start_70 .. :try_end_94} :catchall_e

    .line 1880
    :try_start_94
    monitor-exit v0
    :try_end_95
    .catchall {:try_start_94 .. :try_end_95} :catchall_e

    return v3

    .line 1883
    :cond_96
    :try_start_96
    const-string v2, "bonjour"

    aget-object v6, v5, v3

    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b8

    .line 1884
    aget-object v2, v5, v4
    :try_end_a2
    .catch Landroid/os/RemoteException; {:try_start_96 .. :try_end_a2} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_96 .. :try_end_a2} :catch_79
    .catchall {:try_start_96 .. :try_end_a2} :catchall_e

    if-eqz v2, :cond_24

    .line 1887
    :try_start_a4
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v2
    :try_end_a8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a4 .. :try_end_a8} :catch_af
    .catch Landroid/os/RemoteException; {:try_start_a4 .. :try_end_a8} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_a4 .. :try_end_a8} :catch_79
    .catchall {:try_start_a4 .. :try_end_a8} :catchall_e

    .line 1892
    :try_start_a8
    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v4, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->removeBonjourService([B)V

    goto/16 :goto_24

    .line 1889
    :catch_af
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v2, "Invalid bonjour service description."

    invoke-static {p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b6
    .catch Landroid/os/RemoteException; {:try_start_a8 .. :try_end_b6} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_a8 .. :try_end_b6} :catch_79
    .catchall {:try_start_a8 .. :try_end_b6} :catchall_e

    .line 1890
    :try_start_b6
    monitor-exit v0
    :try_end_b7
    .catchall {:try_start_b6 .. :try_end_b7} :catchall_e

    return v3

    .line 1895
    :cond_b8
    :try_start_b8
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown / unsupported P2P service requested: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v5, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d0
    .catch Landroid/os/RemoteException; {:try_start_b8 .. :try_end_d0} :catch_7b
    .catch Landroid/os/ServiceSpecificException; {:try_start_b8 .. :try_end_d0} :catch_79
    .catchall {:try_start_b8 .. :try_end_d0} :catchall_e

    .line 1896
    :try_start_d0
    monitor-exit v0

    return v3

    .line 1902
    :goto_d2
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 1903
    monitor-exit v0

    return v3

    .line 1899
    :goto_d7
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1900
    monitor-exit v0

    return v3

    .line 1907
    :cond_dc
    monitor-exit v0

    return v4

    .line 1908
    :goto_de
    monitor-exit v0
    :try_end_df
    .catchall {:try_start_d0 .. :try_end_df} :catchall_e

    throw p0
.end method

.method public setClientList(ILjava/lang/String;)Z
    .registers 11

    .line 2624
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2625
    :try_start_3
    const-string v1, "setClientList"

    .line 2626
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2627
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_79

    .line 2629
    :cond_10
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 2630
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Invalid client list"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2631
    monitor-exit v0

    return v3

    .line 2633
    :cond_1f
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getNetwork(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;

    move-result-object p1

    if-nez p1, :cond_2e

    .line 2635
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Invalid network id "

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2636
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_e

    return v3

    .line 2640
    :cond_2e
    :try_start_2e
    const-string v2, "\\s+"

    invoke-virtual {p2, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 2641
    array-length v4, v2

    new-array v4, v4, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;

    move v5, v3

    .line 2643
    :goto_38
    array-length v6, v2

    if-ge v5, v6, :cond_53

    .line 2644
    new-instance v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;

    invoke-direct {v6}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;-><init>()V

    .line 2646
    aget-object v7, v2, v5

    invoke-static {v7}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v7

    iput-object v7, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;->data:[B

    .line 2647
    aput-object v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_38

    :catch_4d
    move-exception p0

    goto :goto_59

    :catch_4f
    move-exception p1

    goto :goto_70

    :catch_51
    move-exception p1

    goto :goto_74

    .line 2649
    :cond_53
    invoke-interface {p1, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pNetwork;->setClientList([Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;)V
    :try_end_56
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_56} :catch_51
    .catch Landroid/os/ServiceSpecificException; {:try_start_2e .. :try_end_56} :catch_4f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2e .. :try_end_56} :catch_4d
    .catchall {:try_start_2e .. :try_end_56} :catchall_e

    const/4 p0, 0x1

    .line 2650
    :try_start_57
    monitor-exit v0

    return p0

    .line 2656
    :goto_59
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal argument "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_77

    .line 2654
    :goto_70
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_77

    .line 2652
    :goto_74
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2658
    :goto_77
    monitor-exit v0

    return v3

    .line 2659
    :goto_79
    monitor-exit v0
    :try_end_7a
    .catchall {:try_start_57 .. :try_end_7a} :catchall_e

    throw p0
.end method

.method protected abstract setCurrentUserIdentity(I)Z
.end method

.method public setGroupIdle(Ljava/lang/String;I)Z
    .registers 8

    .line 701
    const-string v0, "Invalid group timeout value "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 702
    :try_start_5
    const-string v2, "setGroupIdle"

    .line 703
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_12

    .line 704
    monitor-exit v1

    return v4

    :catchall_10
    move-exception p0

    goto :goto_47

    :cond_12
    if-gez p2, :cond_27

    .line 708
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    monitor-exit v1

    return v4

    :cond_27
    if-nez p1, :cond_32

    .line 712
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Group interface name cannot be null."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 713
    monitor-exit v1
    :try_end_31
    .catchall {:try_start_5 .. :try_end_31} :catchall_10

    return v4

    .line 717
    :cond_32
    :try_start_32
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setGroupIdle(Ljava/lang/String;I)V
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_37} :catch_3c
    .catch Landroid/os/ServiceSpecificException; {:try_start_32 .. :try_end_37} :catch_3a
    .catchall {:try_start_32 .. :try_end_37} :catchall_10

    const/4 p0, 0x1

    .line 718
    :try_start_38
    monitor-exit v1

    return p0

    :catch_3a
    move-exception p1

    goto :goto_3e

    :catch_3c
    move-exception p1

    goto :goto_42

    .line 722
    :goto_3e
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_45

    .line 720
    :goto_42
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 724
    :goto_45
    monitor-exit v1

    return v4

    .line 725
    :goto_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_38 .. :try_end_48} :catchall_10

    throw p0
.end method

.method public setListenChannel(I)Z
    .registers 8

    .line 1682
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1683
    :try_start_3
    const-string v1, "setListenChannel"

    .line 1684
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 1685
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_36

    :cond_10
    const/4 v2, 0x1

    if-nez p1, :cond_15

    .line 1690
    monitor-exit v0

    return v2

    :cond_15
    if-eq p1, v2, :cond_20

    const/4 v4, 0x6

    if-eq p1, v4, :cond_20

    const/16 v4, 0xb

    if-eq p1, v4, :cond_20

    .line 1695
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_e

    return v3

    .line 1699
    :cond_20
    :try_start_20
    iget-object v4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    const/16 v5, 0x51

    invoke-interface {v4, p1, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setListenChannel(II)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_27} :catch_2b
    .catch Landroid/os/ServiceSpecificException; {:try_start_20 .. :try_end_27} :catch_29
    .catchall {:try_start_20 .. :try_end_27} :catchall_e

    .line 1700
    :try_start_27
    monitor-exit v0

    return v2

    :catch_29
    move-exception p1

    goto :goto_2d

    :catch_2b
    move-exception p1

    goto :goto_31

    .line 1704
    :goto_2d
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_34

    .line 1702
    :goto_31
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1706
    :goto_34
    monitor-exit v0

    return v3

    .line 1707
    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_27 .. :try_end_37} :catchall_e

    throw p0
.end method

.method public setLogLevel(ZZ)Z
    .registers 6

    .line 176
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_7

    const/4 v1, 0x2

    goto :goto_8

    :cond_7
    const/4 v1, 0x3

    :goto_8
    const/4 v2, 0x0

    if-eqz p1, :cond_f

    if-eqz p2, :cond_f

    const/4 p1, 0x1

    goto :goto_10

    :cond_f
    move p1, v2

    .line 180
    :goto_10
    :try_start_10
    invoke-direct {p0, v1, v2, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->setDebugParams(IZZ)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_16
    move-exception p0

    .line 182
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_10 .. :try_end_18} :catchall_16

    throw p0
.end method

.method public setMacRandomization(Z)Z
    .registers 6

    .line 2732
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2733
    :try_start_3
    const-string v1, "setMacRandomization"

    .line 2734
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2735
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2738
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setMacRandomization(Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2739
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_20

    .line 2743
    :goto_1c
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 2741
    :goto_20
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2745
    :goto_23
    monitor-exit v0

    return v3

    .line 2746
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public setMiracastMode(I)Z
    .registers 7

    .line 2010
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2011
    :try_start_3
    const-string v1, "setMiracastMode"

    .line 2012
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2013
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_2d

    :cond_10
    const/4 v2, 0x1

    if-eq p1, v2, :cond_18

    const/4 v4, 0x2

    if-eq p1, v4, :cond_19

    move v4, v3

    goto :goto_19

    :cond_18
    move v4, v2

    .line 2027
    :cond_19
    :goto_19
    :try_start_19
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setMiracastMode(B)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_1e} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_19 .. :try_end_1e} :catch_20
    .catchall {:try_start_19 .. :try_end_1e} :catchall_e

    .line 2028
    :try_start_1e
    monitor-exit v0

    return v2

    :catch_20
    move-exception p1

    goto :goto_24

    :catch_22
    move-exception p1

    goto :goto_28

    .line 2032
    :goto_24
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2b

    .line 2030
    :goto_28
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2034
    :goto_2b
    monitor-exit v0

    return v3

    .line 2035
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1e .. :try_end_2e} :catchall_e

    throw p0
.end method

.method public setOperatingChannel(ILjava/util/List;)Z
    .registers 10

    .line 1720
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1721
    :try_start_3
    const-string v1, "setOperatingChannel"

    .line 1722
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_11

    .line 1723
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto/16 :goto_ac

    :cond_11
    if-nez p2, :cond_15

    .line 1726
    monitor-exit v0

    return v3

    .line 1729
    :cond_15
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x1

    if-lt p1, v4, :cond_4d

    const/16 v5, 0xa5

    if-gt p1, v5, :cond_4d

    const/16 v5, 0xe

    if-gt p1, v5, :cond_28

    const/16 v5, 0x967

    goto :goto_2a

    :cond_28
    const/16 v5, 0x1388

    :goto_2a
    mul-int/lit8 p1, p1, 0x5

    add-int/2addr v5, p1

    .line 1732
    new-instance p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;

    invoke-direct {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;-><init>()V

    const/16 v6, 0x3e8

    .line 1733
    iput v6, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;->min:I

    add-int/lit8 v6, v5, -0x5

    .line 1734
    iput v6, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;->max:I

    .line 1735
    new-instance v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;

    invoke-direct {v6}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;-><init>()V

    add-int/lit8 v5, v5, 0x5

    .line 1736
    iput v5, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;->min:I

    const/16 v5, 0x1770

    .line 1737
    iput v5, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;->max:I

    .line 1738
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1739
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1741
    :cond_4d
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-eqz p1, :cond_80

    .line 1742
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_57
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_80

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/CoexUnsafeChannel;

    .line 1744
    invoke-virtual {p2}, Landroid/net/wifi/CoexUnsafeChannel;->getChannel()I

    move-result v5

    invoke-virtual {p2}, Landroid/net/wifi/CoexUnsafeChannel;->getBand()I

    move-result p2

    .line 1743
    invoke-static {v5, p2}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result p2

    .line 1745
    new-instance v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;

    invoke-direct {v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;-><init>()V

    add-int/lit8 v6, p2, -0x6

    .line 1748
    iput v6, v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;->min:I

    add-int/lit8 p2, p2, 0x4

    .line 1749
    iput p2, v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;->max:I

    .line 1750
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_57

    .line 1754
    :cond_80
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;

    move p2, v3

    .line 1755
    :goto_87
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge p2, v5, :cond_98

    .line 1756
    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;

    aput-object v5, p1, p2
    :try_end_95
    .catchall {:try_start_3 .. :try_end_95} :catchall_e

    add-int/lit8 p2, p2, 0x1

    goto :goto_87

    .line 1760
    :cond_98
    :try_start_98
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setDisallowedFrequencies([Lcom/android/wifi/x/android/hardware/wifi/supplicant/FreqRange;)V
    :try_end_9d
    .catch Landroid/os/RemoteException; {:try_start_98 .. :try_end_9d} :catch_a1
    .catch Landroid/os/ServiceSpecificException; {:try_start_98 .. :try_end_9d} :catch_9f
    .catchall {:try_start_98 .. :try_end_9d} :catchall_e

    .line 1761
    :try_start_9d
    monitor-exit v0

    return v4

    :catch_9f
    move-exception p1

    goto :goto_a3

    :catch_a1
    move-exception p1

    goto :goto_a7

    .line 1765
    :goto_a3
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_aa

    .line 1763
    :goto_a7
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1767
    :goto_aa
    monitor-exit v0

    return v3

    .line 1768
    :goto_ac
    monitor-exit v0
    :try_end_ad
    .catchall {:try_start_9d .. :try_end_ad} :catchall_e

    throw p0
.end method

.method public setPowerSave(Ljava/lang/String;Z)Z
    .registers 7

    .line 671
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 672
    :try_start_3
    const-string v1, "setPowerSave"

    .line 673
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 674
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 677
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setPowerSave(Ljava/lang/String;Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 678
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_20

    .line 682
    :goto_1c
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 680
    :goto_20
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 684
    :goto_23
    monitor-exit v0

    return v3

    .line 685
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public setSsidPostfix(Ljava/lang/String;)Z
    .registers 8

    .line 736
    const-string v0, "\""

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 737
    :try_start_5
    const-string v2, "setSsidPostfix"

    .line 738
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_12

    .line 739
    monitor-exit v1

    return v4

    :catchall_10
    move-exception p0

    goto :goto_55

    :cond_12
    if-nez p1, :cond_1d

    .line 743
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Invalid SSID postfix value (null)."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 744
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_5 .. :try_end_1c} :catchall_10

    return v4

    .line 748
    :cond_1d
    :try_start_1d
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 750
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->decodeSsid(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 749
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p1

    .line 748
    invoke-interface {v3, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setSsidPostfix([B)V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_3b} :catch_42
    .catch Landroid/os/ServiceSpecificException; {:try_start_1d .. :try_end_3b} :catch_40
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_3b} :catch_3e
    .catchall {:try_start_1d .. :try_end_3b} :catchall_10

    const/4 p0, 0x1

    .line 751
    :try_start_3c
    monitor-exit v1

    return p0

    :catch_3e
    move-exception p0

    goto :goto_44

    :catch_40
    move-exception p1

    goto :goto_4c

    :catch_42
    move-exception p1

    goto :goto_50

    .line 757
    :goto_44
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v0, "Could not decode SSID."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_53

    .line 755
    :goto_4c
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_53

    .line 753
    :goto_50
    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 759
    :goto_53
    monitor-exit v1

    return v4

    .line 760
    :goto_55
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_3c .. :try_end_56} :catchall_10

    throw p0
.end method

.method public setVendorElements(Ljava/util/Set;)Z
    .registers 7

    .line 2835
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2836
    :try_start_3
    const-string v1, "setVendorElements"

    .line 2837
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2838
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_39

    :cond_10
    if-nez p1, :cond_14

    .line 2841
    monitor-exit v0

    return v3

    .line 2843
    :cond_14
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->convertInformationElementSetToBytes(Ljava/util/Set;)[B

    move-result-object p1

    if-nez p1, :cond_23

    .line 2846
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Cannot convert vendor elements to bytes."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2847
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_e

    return v3

    .line 2850
    :cond_23
    :try_start_23
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    const/4 v4, 0x2

    invoke-interface {v2, v4, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setVendorElements(I[B)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_29} :catch_2e
    .catch Landroid/os/ServiceSpecificException; {:try_start_23 .. :try_end_29} :catch_2c
    .catchall {:try_start_23 .. :try_end_29} :catchall_e

    const/4 p0, 0x1

    .line 2852
    :try_start_2a
    monitor-exit v0

    return p0

    :catch_2c
    move-exception p1

    goto :goto_30

    :catch_2e
    move-exception p1

    goto :goto_34

    .line 2856
    :goto_30
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_37

    .line 2854
    :goto_34
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2858
    :goto_37
    monitor-exit v0

    return v3

    .line 2859
    :goto_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_2a .. :try_end_3a} :catchall_e

    throw p0
.end method

.method public setWfdDeviceInfo(Ljava/lang/String;)Z
    .registers 6

    .line 2213
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2214
    :try_start_3
    const-string v1, "setWfdDeviceInfo"

    .line 2215
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2216
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_3d

    :cond_10
    if-nez p1, :cond_1b

    .line 2219
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Cannot parse null WFD info string."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2220
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_e

    return v3

    .line 2225
    :cond_1b
    :try_start_1b
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_1f} :catch_34
    .catchall {:try_start_1b .. :try_end_1f} :catchall_e

    .line 2232
    :try_start_1f
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setWfdDeviceInfo([B)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_24} :catch_29
    .catch Landroid/os/ServiceSpecificException; {:try_start_1f .. :try_end_24} :catch_27
    .catchall {:try_start_1f .. :try_end_24} :catchall_e

    const/4 p0, 0x1

    .line 2233
    :try_start_25
    monitor-exit v0

    return p0

    :catch_27
    move-exception p1

    goto :goto_2b

    :catch_29
    move-exception p1

    goto :goto_2f

    .line 2237
    :goto_2b
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_32

    .line 2235
    :goto_2f
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2239
    :goto_32
    monitor-exit v0

    return v3

    .line 2227
    :catch_34
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Could not parse WFD Device Info string."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2228
    monitor-exit v0

    return v3

    .line 2240
    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_25 .. :try_end_3e} :catchall_e

    throw p0
.end method

.method public setWfdR2DeviceInfo(Ljava/lang/String;)Z
    .registers 6

    .line 2757
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2758
    :try_start_3
    const-string v1, "setWfdR2DeviceInfo"

    const/4 v2, 0x0

    if-nez p1, :cond_13

    .line 2760
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Cannot parse null WFD info string."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2761
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_11

    return v2

    :catchall_11
    move-exception p0

    goto :goto_3d

    .line 2766
    :cond_13
    :try_start_13
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_17
    .catch Ljava/lang/IllegalArgumentException; {:try_start_13 .. :try_end_17} :catch_34
    .catchall {:try_start_13 .. :try_end_17} :catchall_11

    .line 2772
    :try_start_17
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1f

    .line 2773
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_17 .. :try_end_1e} :catchall_11

    return v2

    .line 2776
    :cond_1f
    :try_start_1f
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v3, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setWfdR2DeviceInfo([B)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_24} :catch_29
    .catch Landroid/os/ServiceSpecificException; {:try_start_1f .. :try_end_24} :catch_27
    .catchall {:try_start_1f .. :try_end_24} :catchall_11

    const/4 p0, 0x1

    .line 2777
    :try_start_25
    monitor-exit v0

    return p0

    :catch_27
    move-exception p1

    goto :goto_2b

    :catch_29
    move-exception p1

    goto :goto_2f

    .line 2781
    :goto_2b
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_32

    .line 2779
    :goto_2f
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2783
    :goto_32
    monitor-exit v0

    return v2

    .line 2768
    :catch_34
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Could not parse WFD R2 Device Info string."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2769
    monitor-exit v0

    return v2

    .line 2784
    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_25 .. :try_end_3e} :catchall_11

    throw p0
.end method

.method public setWpsConfigMethods(Ljava/lang/String;)Z
    .registers 8

    .line 2484
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2485
    :try_start_3
    const-string v1, "setWpsConfigMethods"

    .line 2486
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2487
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_3b

    .line 2491
    :cond_10
    const-string v2, "\\s+"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    move v2, v3

    move v4, v2

    .line 2492
    :goto_18
    array-length v5, p1

    if-ge v2, v5, :cond_26

    .line 2493
    aget-object v5, p1, v2

    invoke-static {v5}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->stringToWpsConfigMethod(Ljava/lang/String;)S

    move-result v5
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_e

    or-int/2addr v4, v5

    int-to-short v4, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 2497
    :cond_26
    :try_start_26
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setWpsConfigMethods(I)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_2b} :catch_30
    .catch Landroid/os/ServiceSpecificException; {:try_start_26 .. :try_end_2b} :catch_2e
    .catchall {:try_start_26 .. :try_end_2b} :catchall_e

    const/4 p0, 0x1

    .line 2498
    :try_start_2c
    monitor-exit v0

    return p0

    :catch_2e
    move-exception p1

    goto :goto_32

    :catch_30
    move-exception p1

    goto :goto_36

    .line 2502
    :goto_32
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_39

    .line 2500
    :goto_36
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2504
    :goto_39
    monitor-exit v0

    return v3

    .line 2505
    :goto_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_2c .. :try_end_3c} :catchall_e

    throw p0
.end method

.method public setWpsDeviceName(Ljava/lang/String;)Z
    .registers 6

    .line 2415
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2416
    :try_start_3
    const-string v1, "setWpsDeviceName"

    .line 2417
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2418
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_29

    :cond_10
    if-nez p1, :cond_14

    .line 2421
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_e

    return v3

    .line 2424
    :cond_14
    :try_start_14
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setWpsDeviceName(Ljava/lang/String;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_19} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_14 .. :try_end_19} :catch_1c
    .catchall {:try_start_14 .. :try_end_19} :catchall_e

    const/4 p0, 0x1

    .line 2425
    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    goto :goto_20

    :catch_1e
    move-exception p1

    goto :goto_24

    .line 2429
    :goto_20
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2427
    :goto_24
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2431
    :goto_27
    monitor-exit v0

    return v3

    .line 2432
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_1a .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public setWpsDeviceType(Ljava/lang/String;)Z
    .registers 10

    .line 2443
    const-string v0, "Malformed WPS device type "

    const/4 v1, 0x0

    :try_start_3
    sget-object v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->WPS_DEVICE_TYPE_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 2444
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_6f

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v3

    const/4 v4, 0x3

    if-eq v3, v4, :cond_17

    goto :goto_6f

    :cond_17
    const/4 v0, 0x1

    .line 2448
    invoke-virtual {v2, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result v3

    const/4 v5, 0x2

    .line 2449
    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v5

    .line 2450
    invoke-virtual {v2, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result v2

    const/16 v4, 0x8

    .line 2452
    new-array v4, v4, [B

    .line 2453
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v6

    sget-object v7, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 2454
    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2455
    invoke-virtual {v6, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 2456
    invoke-virtual {v6, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2457
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_4b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_4b} :catch_6d

    .line 2458
    :try_start_4b
    const-string v3, "setWpsDeviceType"

    .line 2459
    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_57

    .line 2460
    monitor-exit v2
    :try_end_54
    .catchall {:try_start_4b .. :try_end_54} :catchall_55

    return v1

    :catchall_55
    move-exception p0

    goto :goto_6b

    .line 2463
    :cond_57
    :try_start_57
    iget-object v5, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v5, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->setWpsDeviceType([B)V
    :try_end_5c
    .catch Landroid/os/RemoteException; {:try_start_57 .. :try_end_5c} :catch_60
    .catch Landroid/os/ServiceSpecificException; {:try_start_57 .. :try_end_5c} :catch_5e
    .catchall {:try_start_57 .. :try_end_5c} :catchall_55

    .line 2464
    :try_start_5c
    monitor-exit v2

    return v0

    :catch_5e
    move-exception v0

    goto :goto_62

    :catch_60
    move-exception v0

    goto :goto_66

    .line 2468
    :goto_62
    invoke-virtual {p0, v0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_69

    .line 2466
    :goto_66
    invoke-virtual {p0, v0, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2470
    :goto_69
    monitor-exit v2

    goto :goto_94

    :goto_6b
    monitor-exit v2
    :try_end_6c
    .catchall {:try_start_5c .. :try_end_6c} :catchall_55

    :try_start_6c
    throw p0

    :catch_6d
    move-exception p0

    goto :goto_81

    .line 2445
    :cond_6f
    :goto_6f
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_80
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6c .. :try_end_80} :catch_6d

    return v1

    .line 2472
    :goto_81
    const-string v0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Illegal argument "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_94
    return v1
.end method

.method public setupIface(Ljava/lang/String;I)Z
    .registers 8

    .line 211
    const-string v0, "Unable to register callback for iface "

    const-string v1, "Unable to add iface "

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 212
    :try_start_7
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    const/4 v4, 0x0

    if-eqz v3, :cond_10

    .line 214
    monitor-exit v2

    return v4

    :catchall_e
    move-exception p0

    goto :goto_60

    .line 216
    :cond_10
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->setCurrentUserIdentity(I)Z

    move-result p2

    if-nez p2, :cond_18

    .line 217
    monitor-exit v2

    return v4

    .line 219
    :cond_18
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->addIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    move-result-object p2

    if-nez p2, :cond_31

    .line 221
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    monitor-exit v2

    return v4

    .line 224
    :cond_31
    iput-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    .line 226
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    if-eqz p2, :cond_5d

    .line 227
    new-instance p2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    .line 229
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v3

    invoke-direct {p2, p1, v1, v3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;-><init>(Ljava/lang/String;Lcom/android/server/wifi/p2p/WifiP2pMonitor;I)V

    .line 230
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;)Z

    move-result v1

    if-nez v1, :cond_5b

    .line 231
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    monitor-exit v2

    return v4

    .line 234
    :cond_5b
    iput-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;

    :cond_5d
    const/4 p0, 0x1

    .line 236
    monitor-exit v2

    return p0

    .line 237
    :goto_60
    monitor-exit v2
    :try_end_61
    .catchall {:try_start_7 .. :try_end_61} :catchall_e

    throw p0
.end method

.method public startUsdBasedServiceAdvertisement(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedLocalServiceAdvertisementConfig;I)I
    .registers 9

    .line 3032
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3033
    :try_start_3
    const-string v1, "startUsdBasedServiceAdvertisement"

    .line 3034
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, -0x1

    if-nez v2, :cond_10

    .line 3035
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_62

    .line 3037
    :cond_10
    iget-boolean v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v2, :cond_1d

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v2

    const/4 v4, 0x4

    if-ge v2, v4, :cond_1d

    .line 3038
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_e

    return v3

    :cond_1d
    if-eqz p1, :cond_60

    if-nez p2, :cond_22

    goto :goto_60

    .line 3044
    :cond_22
    :try_start_22
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceAdvertisementConfig;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceAdvertisementConfig;-><init>()V

    .line 3046
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;->getServiceName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceAdvertisementConfig;->serviceName:Ljava/lang/String;

    .line 3048
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;->getServiceProtocolType()I

    move-result v4

    iput v4, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceAdvertisementConfig;->serviceProtocolType:I

    .line 3050
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;->getServiceSpecificInfo()[B

    move-result-object v4

    if-eqz v4, :cond_42

    .line 3051
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;->getServiceSpecificInfo()[B

    move-result-object p1

    goto :goto_45

    :catch_3e
    move-exception p1

    goto :goto_57

    :catch_40
    move-exception p1

    goto :goto_5b

    :cond_42
    const/4 p1, 0x0

    new-array p1, p1, [B

    :goto_45
    iput-object p1, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceAdvertisementConfig;->serviceSpecificInfo:[B

    .line 3052
    invoke-virtual {p2}, Landroid/net/wifi/p2p/WifiP2pUsdBasedLocalServiceAdvertisementConfig;->getFrequencyMhz()I

    move-result p1

    iput p1, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceAdvertisementConfig;->frequencyMHz:I

    .line 3053
    iput p3, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceAdvertisementConfig;->timeoutInSeconds:I

    .line 3054
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->startUsdBasedServiceAdvertisement(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceAdvertisementConfig;)I

    move-result p0
    :try_end_55
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_55} :catch_40
    .catch Landroid/os/ServiceSpecificException; {:try_start_22 .. :try_end_55} :catch_3e
    .catchall {:try_start_22 .. :try_end_55} :catchall_e

    :try_start_55
    monitor-exit v0

    return p0

    .line 3059
    :goto_57
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_5e

    .line 3057
    :goto_5b
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3061
    :goto_5e
    monitor-exit v0

    return v3

    .line 3041
    :cond_60
    :goto_60
    monitor-exit v0

    return v3

    .line 3062
    :goto_62
    monitor-exit v0
    :try_end_63
    .catchall {:try_start_55 .. :try_end_63} :catchall_e

    throw p0
.end method

.method public startUsdBasedServiceDiscovery(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;I)I
    .registers 10

    .line 2952
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2953
    :try_start_3
    const-string v1, "startUsdBasedServiceDiscovery"

    .line 2954
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, -0x1

    if-nez v2, :cond_11

    .line 2955
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto/16 :goto_85

    .line 2957
    :cond_11
    iget-boolean v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v2, :cond_1e

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v2

    const/4 v4, 0x4

    if-ge v2, v4, :cond_1e

    .line 2958
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_e

    return v3

    :cond_1e
    if-eqz p1, :cond_83

    if-nez p2, :cond_23

    goto :goto_83

    .line 2964
    :cond_23
    :try_start_23
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryConfig;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryConfig;-><init>()V

    .line 2966
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;->getServiceName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryConfig;->serviceName:Ljava/lang/String;

    .line 2968
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;->getServiceProtocolType()I

    move-result v4

    iput v4, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryConfig;->serviceProtocolType:I

    .line 2970
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;->getServiceSpecificInfo()[B

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_44

    .line 2971
    invoke-virtual {p1}, Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;->getServiceSpecificInfo()[B

    move-result-object p1

    goto :goto_46

    :catch_40
    move-exception p1

    goto :goto_7a

    :catch_42
    move-exception p1

    goto :goto_7e

    :cond_44
    new-array p1, v5, [B

    :goto_46
    iput-object p1, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryConfig;->serviceSpecificInfo:[B

    .line 2972
    invoke-virtual {p2}, Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;->getBand()I

    move-result p1

    if-eq p1, v3, :cond_59

    .line 2975
    invoke-virtual {p2}, Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;->getBand()I

    move-result p1

    .line 2974
    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->scanResultBandMaskToSupplicantHalWifiBandMask(I)I

    move-result p1

    iput p1, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryConfig;->bandMask:I

    goto :goto_5b

    .line 2977
    :cond_59
    iput v5, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryConfig;->bandMask:I

    .line 2980
    :goto_5b
    invoke-virtual {p2}, Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;->getFrequenciesMhz()[I

    move-result-object p1

    iput-object p1, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryConfig;->frequencyListMhz:[I

    .line 2982
    invoke-virtual {p2}, Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;->getFrequenciesMhz()[I

    move-result-object p1

    if-eqz p1, :cond_6c

    .line 2983
    invoke-virtual {p2}, Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;->getFrequenciesMhz()[I

    move-result-object p1

    goto :goto_6e

    :cond_6c
    new-array p1, v5, [I

    :goto_6e
    iput-object p1, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryConfig;->frequencyListMhz:[I

    .line 2984
    iput p3, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryConfig;->timeoutInSeconds:I

    .line 2985
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->startUsdBasedServiceDiscovery(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryConfig;)I

    move-result p0
    :try_end_78
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_78} :catch_42
    .catch Landroid/os/ServiceSpecificException; {:try_start_23 .. :try_end_78} :catch_40
    .catchall {:try_start_23 .. :try_end_78} :catchall_e

    :try_start_78
    monitor-exit v0

    return p0

    .line 2990
    :goto_7a
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_81

    .line 2988
    :goto_7e
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2992
    :goto_81
    monitor-exit v0

    return v3

    .line 2961
    :cond_83
    :goto_83
    monitor-exit v0

    return v3

    .line 2993
    :goto_85
    monitor-exit v0
    :try_end_86
    .catchall {:try_start_78 .. :try_end_86} :catchall_e

    throw p0
.end method

.method public startWpsPbc(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 2048
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2049
    :try_start_3
    const-string v1, "startWpsPbc"

    .line 2050
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2051
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_42

    .line 2053
    :cond_10
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 2054
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Group name required when requesting WPS PBC. Got empty string."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2055
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_e

    return v3

    .line 2061
    :cond_1f
    :try_start_1f
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p2
    :try_end_23
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f .. :try_end_23} :catch_38
    .catchall {:try_start_1f .. :try_end_23} :catchall_e

    .line 2068
    :try_start_23
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->startWpsPbc(Ljava/lang/String;[B)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_28} :catch_2d
    .catch Landroid/os/ServiceSpecificException; {:try_start_23 .. :try_end_28} :catch_2b
    .catchall {:try_start_23 .. :try_end_28} :catchall_e

    const/4 p0, 0x1

    .line 2069
    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception p1

    goto :goto_2f

    :catch_2d
    move-exception p1

    goto :goto_33

    .line 2073
    :goto_2f
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_36

    .line 2071
    :goto_33
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2075
    :goto_36
    monitor-exit v0

    return v3

    :catch_38
    move-exception p0

    .line 2063
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string p2, "Could not parse BSSID."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2064
    monitor-exit v0

    return v3

    .line 2076
    :goto_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_29 .. :try_end_43} :catchall_e

    throw p0
.end method

.method public startWpsPinDisplay(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 2121
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2122
    :try_start_3
    const-string v1, "startWpsPinDisplay"

    .line 2123
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2124
    monitor-exit v0

    return-object v3

    :catchall_e
    move-exception p0

    goto :goto_42

    .line 2126
    :cond_10
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 2127
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Group name required when requesting WPS KEYPAD."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2128
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_e

    return-object v3

    .line 2134
    :cond_1f
    :try_start_1f
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p2
    :try_end_23
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f .. :try_end_23} :catch_38
    .catchall {:try_start_1f .. :try_end_23} :catchall_e

    .line 2141
    :try_start_23
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->startWpsPinDisplay(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_29} :catch_2d
    .catch Landroid/os/ServiceSpecificException; {:try_start_23 .. :try_end_29} :catch_2b
    .catchall {:try_start_23 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return-object p0

    :catch_2b
    move-exception p1

    goto :goto_2f

    :catch_2d
    move-exception p1

    goto :goto_33

    .line 2145
    :goto_2f
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_36

    .line 2143
    :goto_33
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2147
    :goto_36
    monitor-exit v0

    return-object v3

    :catch_38
    move-exception p0

    .line 2136
    const-string p1, "SupplicantP2pIfaceHalAidlImpl"

    const-string p2, "Could not parse BSSID."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2137
    monitor-exit v0

    return-object v3

    .line 2148
    :goto_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_29 .. :try_end_43} :catchall_e

    throw p0
.end method

.method public startWpsPinKeypad(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 2087
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2088
    :try_start_3
    const-string v1, "startWpsPinKeypad"

    .line 2089
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 2090
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_43

    .line 2092
    :cond_10
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 2093
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "Group name required when requesting WPS KEYPAD."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2094
    monitor-exit v0

    return v3

    .line 2096
    :cond_1f
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 2097
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string p1, "PIN required when requesting WPS KEYPAD."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2098
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_e

    return v3

    .line 2102
    :cond_2e
    :try_start_2e
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->startWpsPinKeypad(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_33} :catch_38
    .catch Landroid/os/ServiceSpecificException; {:try_start_2e .. :try_end_33} :catch_36
    .catchall {:try_start_2e .. :try_end_33} :catchall_e

    const/4 p0, 0x1

    .line 2103
    :try_start_34
    monitor-exit v0

    return p0

    :catch_36
    move-exception p1

    goto :goto_3a

    :catch_38
    move-exception p1

    goto :goto_3e

    .line 2107
    :goto_3a
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_41

    .line 2105
    :goto_3e
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2109
    :goto_41
    monitor-exit v0

    return v3

    .line 2110
    :goto_43
    monitor-exit v0
    :try_end_44
    .catchall {:try_start_34 .. :try_end_44} :catchall_e

    throw p0
.end method

.method public stopFind()Z
    .registers 5

    .line 598
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 599
    :try_start_3
    const-string v1, "stopFind"

    .line 600
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 601
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 604
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->stopFind()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 605
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_20

    .line 609
    :goto_1c
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 607
    :goto_20
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 611
    :goto_23
    monitor-exit v0

    return v3

    .line 612
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public stopUsdBasedServiceAdvertisement(I)V
    .registers 6

    .line 3072
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3073
    :try_start_3
    const-string v1, "stopUsdBasedServiceAdvertisement"

    .line 3074
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f

    .line 3075
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_2f

    .line 3077
    :cond_f
    iget-boolean v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v2, :cond_1c

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v2

    const/4 v3, 0x4

    if-ge v2, v3, :cond_1c

    .line 3078
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_d

    return-void

    .line 3081
    :cond_1c
    :try_start_1c
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->stopUsdBasedServiceAdvertisement(I)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_21} :catch_24
    .catch Landroid/os/ServiceSpecificException; {:try_start_1c .. :try_end_21} :catch_22
    .catchall {:try_start_1c .. :try_end_21} :catchall_d

    goto :goto_2d

    :catch_22
    move-exception p1

    goto :goto_26

    :catch_24
    move-exception p1

    goto :goto_2a

    .line 3085
    :goto_26
    :try_start_26
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2d

    .line 3083
    :goto_2a
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3087
    :goto_2d
    monitor-exit v0

    return-void

    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_26 .. :try_end_30} :catchall_d

    throw p0
.end method

.method public stopUsdBasedServiceDiscovery(I)V
    .registers 6

    .line 3003
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3004
    :try_start_3
    const-string v1, "stopUsdBasedServiceDiscovery"

    .line 3005
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f

    .line 3006
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_2f

    .line 3008
    :cond_f
    iget-boolean v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v2, :cond_1c

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v2

    const/4 v3, 0x4

    if-ge v2, v3, :cond_1c

    .line 3009
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_d

    return-void

    .line 3012
    :cond_1c
    :try_start_1c
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->stopUsdBasedServiceDiscovery(I)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_21} :catch_24
    .catch Landroid/os/ServiceSpecificException; {:try_start_1c .. :try_end_21} :catch_22
    .catchall {:try_start_1c .. :try_end_21} :catchall_d

    goto :goto_2d

    :catch_22
    move-exception p1

    goto :goto_26

    :catch_24
    move-exception p1

    goto :goto_2a

    .line 3016
    :goto_26
    :try_start_26
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2d

    .line 3014
    :goto_2a
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3018
    :goto_2d
    monitor-exit v0

    return-void

    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_26 .. :try_end_30} :catchall_d

    throw p0
.end method

.method protected supplicantServiceDiedHandler()V
    .registers 3

    .line 298
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 299
    :try_start_4
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    .line 300
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    const/4 v1, 0x0

    .line 301
    iput-boolean v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mInitializationStarted:Z

    .line 302
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    if-eqz p0, :cond_15

    .line 303
    invoke-interface {p0}, Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;->onDeath()V

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_17

    .line 305
    :cond_15
    :goto_15
    monitor-exit v0

    return-void

    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_4 .. :try_end_18} :catchall_13

    throw p0
.end method

.method public teardownIface(Ljava/lang/String;)Z
    .registers 6

    .line 272
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 274
    :try_start_3
    const-string v1, "teardownIface"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 275
    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_41

    .line 276
    :cond_10
    const-string v1, "teardownIface"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1a

    .line 277
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_e

    return v2

    .line 281
    :cond_1a
    :try_start_1a
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/IfaceInfo;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/IfaceInfo;-><init>()V

    .line 282
    iput-object p1, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/IfaceInfo;->name:Ljava/lang/String;

    const/4 p1, 0x1

    .line 283
    iput p1, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/IfaceInfo;->type:I

    .line 284
    iget-object v3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v3, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->removeInterface(Lcom/android/wifi/x/android/hardware/wifi/supplicant/IfaceInfo;)V

    const/4 v1, 0x0

    .line 285
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    .line 286
    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_2e} :catch_32
    .catch Landroid/os/ServiceSpecificException; {:try_start_1a .. :try_end_2e} :catch_30
    .catchall {:try_start_1a .. :try_end_2e} :catchall_e

    .line 287
    :try_start_2e
    monitor-exit v0

    return p1

    :catch_30
    move-exception p1

    goto :goto_34

    :catch_32
    move-exception p1

    goto :goto_3a

    .line 291
    :goto_34
    const-string v1, "teardownIface"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_3f

    .line 289
    :goto_3a
    const-string v1, "teardownIface"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 293
    :goto_3f
    monitor-exit v0

    return v2

    .line 294
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_2e .. :try_end_42} :catchall_e

    throw p0
.end method

.method public terminate()V
    .registers 5

    .line 3231
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3233
    :try_start_3
    const-string v1, "terminate"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 3234
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_52

    .line 3236
    :cond_f
    const-string v1, "SupplicantP2pIfaceHalAidlImpl"

    const-string v2, "Terminate supplicant service"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_d

    .line 3238
    :try_start_16
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    .line 3239
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->terminate()V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_23} :catch_24
    .catchall {:try_start_16 .. :try_end_23} :catchall_d

    goto :goto_2a

    :catch_24
    move-exception v1

    .line 3241
    :try_start_25
    const-string v2, "terminate"

    invoke-virtual {p0, v1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3243
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_25 .. :try_end_2b} :catchall_d

    .line 3247
    :try_start_2b
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_42

    .line 3248
    const-string v0, "SupplicantP2pIfaceHalAidlImpl"

    const-string v1, "Timed out waiting for confirmation of supplicant death"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3249
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->supplicantServiceDiedHandler()V

    goto :goto_51

    .line 3251
    :cond_42
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string v0, "Got service death confirmation"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_49
    .catch Ljava/lang/InterruptedException; {:try_start_2b .. :try_end_49} :catch_4a

    goto :goto_51

    .line 3254
    :catch_4a
    const-string p0, "SupplicantP2pIfaceHalAidlImpl"

    const-string v0, "Failed to wait for supplicant death"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_51
    return-void

    .line 3243
    :goto_52
    :try_start_52
    monitor-exit v0
    :try_end_53
    .catchall {:try_start_52 .. :try_end_53} :catchall_d

    throw p0
.end method

.method public validateDirInfo(Landroid/net/wifi/p2p/WifiP2pDirInfo;)I
    .registers 7

    .line 3146
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3147
    :try_start_3
    const-string v1, "validateDirInfo"

    .line 3148
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->checkP2pIfaceAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, -0x1

    if-nez v2, :cond_10

    .line 3149
    monitor-exit v0

    return v3

    :catchall_e
    move-exception p0

    goto :goto_50

    .line 3151
    :cond_10
    iget-boolean v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v2, :cond_1d

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getCachedServiceVersion()I

    move-result v2

    const/4 v4, 0x4

    if-ge v2, v4, :cond_1d

    .line 3152
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_e

    return v3

    .line 3155
    :cond_1d
    :try_start_1d
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;-><init>()V

    const/4 v4, 0x1

    .line 3156
    iput v4, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;->cipherVersion:I

    .line 3157
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDirInfo;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;->deviceInterfaceMacAddress:[B

    .line 3158
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDirInfo;->getNonce()[B

    move-result-object v4

    iput-object v4, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;->nonce:[B

    .line 3159
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDirInfo;->getDirTag()[B

    move-result-object p1

    iput-object p1, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;->dirTag:[B

    .line 3160
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mISupplicantP2pIface:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;

    invoke-interface {p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIface;->validateDirInfo(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;)I

    move-result p0
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_41} :catch_45
    .catch Landroid/os/ServiceSpecificException; {:try_start_1d .. :try_end_41} :catch_43
    .catchall {:try_start_1d .. :try_end_41} :catchall_e

    :try_start_41
    monitor-exit v0

    return p0

    :catch_43
    move-exception p1

    goto :goto_47

    :catch_45
    move-exception p1

    goto :goto_4b

    .line 3164
    :goto_47
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_4e

    .line 3162
    :goto_4b
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3166
    :goto_4e
    monitor-exit v0

    return v3

    .line 3167
    :goto_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_41 .. :try_end_51} :catchall_e

    throw p0
.end method
