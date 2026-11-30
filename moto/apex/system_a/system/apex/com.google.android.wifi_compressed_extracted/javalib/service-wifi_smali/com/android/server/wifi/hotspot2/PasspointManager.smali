.class public Lcom/android/server/wifi/hotspot2/PasspointManager;
.super Ljava/lang/Object;
.source "PasspointManager.java"


# static fields
.field private static sPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;


# instance fields
.field private final mAnqpCache:Lcom/android/server/wifi/hotspot2/AnqpCache;

.field private final mAnqpRequestManager:Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

.field private final mAppOps:Landroid/app/AppOpsManager;

.field private final mAppOpsChangedListenerPerApp:Ljava/util/Map;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private mEnabled:Z

.field private final mHandler:Lcom/android/server/wifi/RunnerHandler;

.field private mInjectedPKIXParameters:Ljava/security/cert/PKIXParameters;

.field private final mIsLowMemory:Z

.field private final mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

.field private final mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

.field private final mObjectFactory:Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;

.field private final mPasspointEventHandler:Lcom/android/server/wifi/hotspot2/PasspointEventHandler;

.field private mPasspointNetworkNominateHelper:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

.field private final mPasspointProvisioner:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

.field private mProviderIndex:J

.field private final mProviders:Ljava/util/Map;

.field private final mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

.field private mUseInjectedPKIX:Z

.field private mVerboseLoggingEnabled:Z

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public static synthetic $r8$lambda$4e47haFsrMJuWXma3_4sULVUazU(Lcom/android/server/wifi/hotspot2/PasspointManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->lambda$new$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$RyVIN7B3GuDedoutbFNb3Gezy34(Ljava/lang/String;)Ljava/util/Map;
    .registers 1

    .line 1096
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$aX2s_WopyYVU-Az5-3o6uViRoys(Lcom/android/server/wifi/hotspot2/PasspointManager;Landroid/util/Pair;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->lambda$matchProvider$3(Landroid/util/Pair;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$mf54yQXgctsAF5IwVg1n8yIM914(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/android/server/wifi/hotspot2/PasspointProvider;)V
    .registers 4

    .line 305
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConnectChoice()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_19

    const/4 p0, 0x0

    const/4 v0, 0x0

    .line 306
    invoke-virtual {p2, p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setUserConnectChoice(Ljava/lang/String;I)V

    .line 307
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-nez p0, :cond_19

    const/4 p0, 0x1

    .line 308
    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_19
    return-void
.end method

.method public static synthetic $r8$lambda$sdbcCZucRRbXAUDsjTOChB_aot4(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/PasspointProvider;)Z
    .registers 2

    .line 348
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$v8FizAYFKDZ1smrY_3L27Kcrw_4(Ljava/lang/Integer;)Ljava/util/List;
    .registers 1

    .line 1098
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$zvjarUfihwMsxA-WDE5mTmV6ZS0(Lcom/android/server/wifi/hotspot2/PasspointProvider;)V
    .registers 2

    const/4 v0, 0x0

    .line 1698
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setAnonymousIdentity(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAnqpCache(Lcom/android/server/wifi/hotspot2/PasspointManager;)Lcom/android/server/wifi/hotspot2/AnqpCache;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpCache:Lcom/android/server/wifi/hotspot2/AnqpCache;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAnqpRequestManager(Lcom/android/server/wifi/hotspot2/PasspointManager;)Lcom/android/server/wifi/hotspot2/ANQPRequestManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpRequestManager:Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAppOps(Lcom/android/server/wifi/hotspot2/PasspointManager;)Landroid/app/AppOpsManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAppOps:Landroid/app/AppOpsManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/wifi/hotspot2/PasspointManager;)Lcom/android/server/wifi/RunnerHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProviderIndex(Lcom/android/server/wifi/hotspot2/PasspointManager;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviderIndex:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmProviders(Lcom/android/server/wifi/hotspot2/PasspointManager;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/hotspot2/PasspointManager;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmProviderIndex(Lcom/android/server/wifi/hotspot2/PasspointManager;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviderIndex:J

    return-void
.end method

.method static bridge synthetic -$$Nest$monUserConnectChoiceRemove(Lcom/android/server/wifi/hotspot2/PasspointManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->onUserConnectChoiceRemove(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monUserConnectChoiceSet(Lcom/android/server/wifi/hotspot2/PasspointManager;Ljava/util/List;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hotspot2/PasspointManager;->onUserConnectChoiceSet(Ljava/util/List;Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartTrackingAppOpsChange(Lcom/android/server/wifi/hotspot2/PasspointManager;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->startTrackingAppOpsChange(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/RunnerHandler;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/WifiSettingsStore;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/MacAddressUtil;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V
    .registers 20

    move-object v0, p9

    move-object/from16 v1, p11

    move-object/from16 v2, p12

    .line 378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAppOpsChangedListenerPerApp:Ljava/util/Map;

    const/4 v3, 0x0

    .line 153
    iput-boolean v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mVerboseLoggingEnabled:Z

    .line 155
    iput-boolean v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mEnabled:Z

    .line 1518
    iput-boolean v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mUseInjectedPKIX:Z

    .line 379
    new-instance v3, Lcom/android/server/wifi/hotspot2/PasspointManager$CallbackHandler;

    invoke-direct {v3, p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager$CallbackHandler;-><init>(Lcom/android/server/wifi/hotspot2/PasspointManager;Landroid/content/Context;)V

    invoke-virtual {p7, p2, v3}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->makePasspointEventHandler(Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/hotspot2/PasspointEventHandler$Callbacks;)Lcom/android/server/wifi/hotspot2/PasspointEventHandler;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mPasspointEventHandler:Lcom/android/server/wifi/hotspot2/PasspointEventHandler;

    .line 381
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 382
    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    .line 383
    iput-object p5, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    .line 384
    iput-object p7, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mObjectFactory:Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;

    .line 385
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    .line 386
    invoke-virtual {p7, p6}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->makeAnqpCache(Lcom/android/server/wifi/Clock;)Lcom/android/server/wifi/hotspot2/AnqpCache;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpCache:Lcom/android/server/wifi/hotspot2/AnqpCache;

    .line 387
    invoke-virtual {p7, v3, p6, p2, p3}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->makeANQPRequestManager(Lcom/android/server/wifi/hotspot2/PasspointEventHandler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiInjector;Landroid/os/Handler;)Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpRequestManager:Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

    .line 389
    iput-object p8, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 390
    iput-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const-wide/16 v3, 0x0

    .line 391
    iput-wide v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviderIndex:J

    .line 392
    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 393
    new-instance p2, Lcom/android/server/wifi/hotspot2/PasspointManager$UserDataSourceHandler;

    const/4 v3, 0x0

    invoke-direct {p2, p0, v3}, Lcom/android/server/wifi/hotspot2/PasspointManager$UserDataSourceHandler;-><init>(Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/hotspot2/PasspointManager-IA;)V

    invoke-virtual {p7, p5, v2, p2, p6}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->makePasspointConfigUserStoreData(Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;Lcom/android/server/wifi/Clock;)Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;

    move-result-object p2

    invoke-virtual {p9, p2}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 395
    new-instance p2, Lcom/android/server/wifi/hotspot2/PasspointManager$SharedDataSourceHandler;

    invoke-direct {p2, p0, v3}, Lcom/android/server/wifi/hotspot2/PasspointManager$SharedDataSourceHandler;-><init>(Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/hotspot2/PasspointManager-IA;)V

    invoke-virtual {p7, p2}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->makePasspointConfigSharedStoreData(Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;)Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData;

    move-result-object p2

    invoke-virtual {p9, p2}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 397
    invoke-virtual {p7, p1, p4, p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->makePasspointProvisioner(Landroid/content/Context;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/WifiMetrics;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mPasspointProvisioner:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    .line 399
    const-class p2, Landroid/app/ActivityManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/ActivityManager;

    .line 400
    invoke-virtual {p2}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mIsLowMemory:Z

    .line 401
    const-string p2, "appops"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AppOpsManager;

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAppOps:Landroid/app/AppOpsManager;

    .line 402
    sput-object p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->sPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-object/from16 p1, p13

    .line 403
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

    .line 404
    iput-object p6, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 405
    new-instance p1, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hotspot2/PasspointManager;)V

    invoke-virtual {p3, p1}, Lcom/android/server/wifi/RunnerHandler;->postToFront(Ljava/lang/Runnable;)Z

    move-object/from16 p1, p14

    .line 408
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object p1, p10

    .line 409
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    return-void
.end method

.method public static addLegacyPasspointConfig(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 4

    .line 992
    sget-object v0, Lcom/android/server/wifi/hotspot2/PasspointManager;->sPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    const-string v1, "PasspointManager"

    if-nez v0, :cond_d

    .line 993
    const-string p0, "PasspointManager have not been initialized yet"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 996
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Installing legacy Passpoint configuration: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 997
    sget-object v0, Lcom/android/server/wifi/hotspot2/PasspointManager;->sPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->addWifiConfig(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    return p0
.end method

.method private addWifiConfig(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return v2

    .line 1400
    :cond_8
    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->convertFromWifiConfig(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v4

    if-nez v4, :cond_f

    return v2

    .line 1406
    :cond_f
    iget-object v3, v1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1407
    invoke-virtual {v3}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificateAlias()Ljava/lang/String;

    move-result-object v5

    .line 1408
    invoke-virtual {v3}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificateAlias()Ljava/lang/String;

    move-result-object v6

    .line 1409
    invoke-virtual {v4}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/wifi/hotspot2/pps/Credential;->getUserCredential()Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    move-result-object v7

    const-string v8, "PasspointManager"

    if-eqz v7, :cond_31

    .line 1410
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_31

    .line 1411
    const-string v0, "Missing CA Certificate for user credential"

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1414
    :cond_31
    invoke-virtual {v4}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/wifi/hotspot2/pps/Credential;->getCertCredential()Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;

    move-result-object v7

    if-eqz v7, :cond_53

    .line 1415
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_47

    .line 1416
    const-string v0, "Missing CA certificate for Certificate credential"

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1419
    :cond_47
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_53

    .line 1420
    const-string v0, "Missing client certificate and key for certificate credential"

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_53
    move-object v2, v3

    .line 1427
    new-instance v3, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    iget-object v5, v0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    iget-object v6, v0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-wide v7, v0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviderIndex:J

    const-wide/16 v9, 0x1

    add-long/2addr v9, v7

    iput-wide v9, v0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviderIndex:J

    iget v9, v1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    .line 1430
    invoke-virtual {v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificateAlias()Ljava/lang/String;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    .line 1431
    invoke-virtual {v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificateAlias()Ljava/lang/String;

    move-result-object v13

    iget-object v2, v0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 1432
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getCreatorUserIdInternal()I

    move-result v18

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v17, v2

    invoke-direct/range {v3 .. v18}, Lcom/android/server/wifi/hotspot2/PasspointProvider;-><init>(Landroid/net/wifi/hotspot2/PasspointConfiguration;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;JILjava/lang/String;ZLjava/util/List;Ljava/lang/String;Ljava/lang/String;ZZLcom/android/server/wifi/Clock;I)V

    .line 1433
    iget-boolean v1, v0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mVerboseLoggingEnabled:Z

    invoke-virtual {v3, v1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->enableVerboseLogging(Z)V

    .line 1434
    iget-object v0, v0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-virtual {v4}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    return v0
.end method

.method private blockProvider(Ljava/lang/String;JZI)V
    .registers 6

    .line 1674
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-eqz p0, :cond_d

    .line 1676
    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->blockBssOrEss(JZI)V

    :cond_d
    return-void
.end method

.method private getAllMatchedProviders(Landroid/net/wifi/ScanResult;Z)Ljava/util/List;
    .registers 14

    .line 912
    const-string v0, "PasspointManager"

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mEnabled:Z

    if-nez v1, :cond_9

    .line 913
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 916
    :cond_9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 920
    iget-object v2, p1, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    .line 921
    invoke-static {v2}, Lcom/android/server/wifi/util/InformationElementUtil;->getRoamingConsortiumIE([Landroid/net/wifi/ScanResult$InformationElement;)Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;

    move-result-object v2

    .line 922
    iget-object v3, p1, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    invoke-static {v3}, Lcom/android/server/wifi/util/InformationElementUtil;->getHS2VendorSpecificIE([Landroid/net/wifi/ScanResult$InformationElement;)Lcom/android/server/wifi/util/InformationElementUtil$Vsa;

    move-result-object v3

    .line 928
    :try_start_1a
    iget-object v4, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-static {v4}, Lcom/android/server/wifi/hotspot2/Utils;->parseMac(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1a .. :try_end_20} :catch_124

    .line 933
    iget-object v5, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    iget-wide v8, p1, Landroid/net/wifi/ScanResult;->hessid:J

    iget v10, v3, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->anqpDomainID:I

    invoke-static/range {v5 .. v10}, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->buildKey(Ljava/lang/String;JJI)Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    move-result-object v8

    .line 935
    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpCache:Lcom/android/server/wifi/hotspot2/AnqpCache;

    invoke-virtual {v4, v8}, Lcom/android/server/wifi/hotspot2/AnqpCache;->getEntry(Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;)Lcom/android/server/wifi/hotspot2/ANQPData;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v9, 0x1

    if-nez v4, :cond_56

    if-eqz p2, :cond_44

    move p2, v5

    .line 938
    iget-object v5, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpRequestManager:Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

    iget p0, v2, Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;->anqpOICount:I

    if-lez p0, :cond_3e

    goto :goto_3f

    :cond_3e
    move v9, p2

    :goto_3f
    iget-object v10, v3, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->hsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    invoke-virtual/range {v5 .. v10}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->requestANQPElements(JLcom/android/server/wifi/hotspot2/ANQPNetworkKey;ZLcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;)V

    .line 941
    :cond_44
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "ANQP entry not found for: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_56
    move p2, v5

    .line 945
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_61
    :goto_61
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 946
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 947
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->tryUpdateCarrierId()Z

    move-result v7

    if-eqz v7, :cond_7a

    move v5, v9

    .line 950
    :cond_7a
    iget-boolean v7, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mVerboseLoggingEnabled:Z

    if-eqz v7, :cond_ad

    .line 951
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Matching provider "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v8

    invoke-virtual {v8}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v8

    invoke-virtual {v8}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " with "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 953
    invoke-virtual {v4}, Lcom/android/server/wifi/hotspot2/ANQPData;->getElements()Ljava/util/Map;

    move-result-object v8

    sget-object v10, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPDomName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 951
    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 955
    :cond_ad
    invoke-virtual {v4}, Lcom/android/server/wifi/hotspot2/ANQPData;->getElements()Ljava/util/Map;

    move-result-object v7

    invoke-virtual {v6, v7, v2, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->match(Ljava/util/Map;Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/hotspot2/PasspointMatch;

    move-result-object v7

    .line 957
    sget-object v8, Lcom/android/server/wifi/hotspot2/PasspointMatch;->HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    if-eq v7, v8, :cond_bd

    sget-object v8, Lcom/android/server/wifi/hotspot2/PasspointMatch;->RoamingProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    if-ne v7, v8, :cond_61

    .line 959
    :cond_bd
    invoke-static {v6, v7}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_61

    :cond_c5
    if-eqz v5, :cond_cc

    .line 963
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    .line 965
    :cond_cc
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_10c

    .line 966
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    move v5, p2

    :goto_d7
    if-ge v5, p0, :cond_123

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    add-int/lit8 v5, v5, 0x1

    check-cast p2, Landroid/util/Pair;

    .line 967
    iget-object v2, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    iget-object v3, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 968
    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v3

    .line 969
    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    sget-object v4, Lcom/android/server/wifi/hotspot2/PasspointMatch;->HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    if-ne p2, v4, :cond_fc

    const-string p2, "Home Provider"

    goto :goto_fe

    .line 970
    :cond_fc
    const-string p2, "Roaming Provider"

    :goto_fe
    filled-new-array {v2, v3, p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 967
    const-string v2, "Matched %s to %s as %s"

    invoke-static {v2, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d7

    .line 973
    :cond_10c
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_123

    .line 974
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "No service providers found for "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_123
    return-object v1

    .line 930
    :catch_124
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Invalid BSSID provided in the scan result: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private getPasspointProviderWithPackage(Ljava/lang/String;)Ljava/util/List;
    .registers 3

    .line 347
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 348
    new-instance p0, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda1;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, p0}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    return-object v0
.end method

.method private isExpired(Landroid/net/wifi/hotspot2/PasspointConfiguration;)Z
    .registers 7

    .line 1457
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionExpirationTimeMillis()J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long p0, v0, v2

    if-eqz p0, :cond_3b

    .line 1460
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long p0, v2, v0

    if-ltz p0, :cond_3b

    .line 1464
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v4, "Profile for "

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getServiceFriendlyName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " has expired, expiration time: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", current time: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PasspointManager"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_3b
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$matchProvider$3(Landroid/util/Pair;)Z
    .registers 2

    .line 883
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->isExpired(Landroid/net/wifi/hotspot2/PasspointConfiguration;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$new$2()V
    .registers 4

    .line 406
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    new-instance v1, Lcom/android/server/wifi/hotspot2/PasspointManager$OnNetworkUpdateListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/hotspot2/PasspointManager$OnNetworkUpdateListener;-><init>(Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/hotspot2/PasspointManager-IA;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->addOnNetworkUpdateListener(Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;)V

    return-void
.end method

.method private onUserConnectChoiceRemove(Ljava/lang/String;)V
    .registers 5

    .line 303
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 304
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda6;

    invoke-direct {v2, p1, v0}, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda6;-><init>(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-interface {v1, v2}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 312
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 313
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    :cond_1f
    return-void
.end method

.method private onUserConnectChoiceSet(Ljava/util/List;Ljava/lang/String;I)V
    .registers 6

    .line 319
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiConfiguration;

    .line 320
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-eqz v0, :cond_4

    .line 322
    invoke-virtual {v0, p2, p3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setUserConnectChoice(Ljava/lang/String;I)V

    goto :goto_4

    .line 325
    :cond_22
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-eqz p1, :cond_31

    const/4 p2, 0x0

    const/4 p3, 0x0

    .line 327
    invoke-virtual {p1, p2, p3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setUserConnectChoice(Ljava/lang/String;I)V

    .line 329
    :cond_31
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return-void
.end method

.method private removeProviderInternal(Lcom/android/server/wifi/hotspot2/PasspointProvider;IZ)Z
    .registers 7

    const/4 v0, 0x0

    .line 620
    const-string v1, "UID "

    const-string v2, "PasspointManager"

    if-nez p3, :cond_29

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getCreatorUid()I

    move-result p3

    if-eq p2, p3, :cond_29

    .line 621
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " cannot remove profile created by "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 622
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getCreatorUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 621
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 625
    :cond_29
    iget-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {p3, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToCurrentUserOrDeviceOwner(I)Z

    move-result p3

    if-nez p3, :cond_46

    .line 626
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not visible to the current user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 629
    :cond_46
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->uninstallCertsAndKeys()V

    .line 630
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getPackageName()Ljava/lang/String;

    move-result-object p2

    .line 631
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isFromSuggestion()Z

    move-result p3

    if-nez p3, :cond_60

    .line 634
    iget-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 635
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getWifiConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v0

    .line 634
    invoke-virtual {p3, v0}, Lcom/android/server/wifi/WifiConfigManager;->removePasspointConfiguredNetwork(Ljava/lang/String;)Z

    .line 637
    :cond_60
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object p3

    .line 638
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 639
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0, p3}, Lcom/android/server/wifi/WifiConfigManager;->removeConnectChoiceFromAllNetworks(Ljava/lang/String;)V

    .line 640
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isFromSuggestion()Z

    move-result p1

    if-nez p1, :cond_7d

    .line 642
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    .line 646
    :cond_7d
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAppOpsChangedListenerPerApp:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_92

    .line 647
    invoke-direct {p0, p2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getPasspointProviderWithPackage(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_92

    .line 648
    invoke-direct {p0, p2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->stopTrackingAppOpsChange(Ljava/lang/String;)V

    .line 650
    :cond_92
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Removed Passpoint configuration: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 651
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumPasspointProviderUninstallSuccess()V

    const/4 p0, 0x1

    return p0
.end method

.method private startTrackingAppOpsChange(Ljava/lang/String;I)V
    .registers 5

    .line 354
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAppOpsChangedListenerPerApp:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 355
    :cond_9
    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;-><init>(Lcom/android/server/wifi/hotspot2/PasspointManager;Ljava/lang/String;I)V

    .line 356
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAppOps:Landroid/app/AppOpsManager;

    const-string v1, "android:change_wifi_state"

    invoke-virtual {p2, v1, p1, v0}, Landroid/app/AppOpsManager;->startWatchingMode(Ljava/lang/String;Ljava/lang/String;Landroid/app/AppOpsManager$OnOpChangedListener;)V

    .line 357
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAppOpsChangedListenerPerApp:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private stopTrackingAppOpsChange(Ljava/lang/String;)V
    .registers 3

    .line 361
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAppOpsChangedListenerPerApp:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;

    if-nez v0, :cond_1e

    .line 364
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "No app ops listener found for "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PasspointManager"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 367
    :cond_1e
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAppOps:Landroid/app/AppOpsManager;

    invoke-virtual {p0, v0}, Landroid/app/AppOpsManager;->stopWatchingMode(Landroid/app/AppOpsManager$OnOpChangedListener;)V

    return-void
.end method

.method private updateWifiConfigInWcmIfPresent(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)V
    .registers 7

    .line 443
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 444
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_4a

    .line 447
    :cond_d
    iget-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-eq p4, v1, :cond_12

    goto :goto_4a

    :cond_12
    if-eqz p4, :cond_21

    .line 449
    iget p4, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    if-ne p4, p2, :cond_4a

    iget-object p4, v0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 451
    invoke-static {p4, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_21

    goto :goto_4a

    .line 454
    :cond_21
    iget-object p4, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    const/4 v0, 0x0

    invoke-virtual {p4, p1, p2, p3, v0}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p2

    .line 456
    invoke-virtual {p2}, Lcom/android/server/wifi/NetworkUpdateResult;->isSuccess()Z

    move-result p3

    const-string p4, "PasspointManager"

    if-nez p3, :cond_36

    .line 457
    const-string p0, "Failed to update config in WifiConfigManager"

    invoke-static {p4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 459
    :cond_36
    iget-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p2}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result p2

    iget-boolean p1, p1, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    invoke-virtual {p3, p2, p1}, Lcom/android/server/wifi/WifiConfigManager;->allowAutojoin(IZ)Z

    .line 460
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_4a

    .line 461
    const-string p0, "Updated config in WifiConfigManager"

    invoke-static {p4, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4a
    :goto_4a
    return-void
.end method

.method private verifyCaCert(Ljava/security/cert/X509Certificate;)V
    .registers 6

    .line 1547
    const-string v0, "X.509"

    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0

    .line 1549
    invoke-static {}, Ljava/security/cert/CertPathValidator;->getDefaultType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/security/cert/CertPathValidator;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertPathValidator;

    move-result-object v1

    const/4 v2, 0x1

    .line 1550
    new-array v2, v2, [Ljava/security/cert/X509Certificate;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/security/cert/CertificateFactory;->generateCertPath(Ljava/util/List;)Ljava/security/cert/CertPath;

    move-result-object p1

    .line 1552
    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mUseInjectedPKIX:Z

    if-eqz v0, :cond_23

    .line 1553
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mInjectedPKIXParameters:Ljava/security/cert/PKIXParameters;

    goto :goto_36

    .line 1555
    :cond_23
    const-string p0, "AndroidCAStore"

    invoke-static {p0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object p0

    const/4 v0, 0x0

    .line 1556
    invoke-virtual {p0, v0, v0}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    .line 1557
    new-instance v0, Ljava/security/cert/PKIXParameters;

    invoke-direct {v0, p0}, Ljava/security/cert/PKIXParameters;-><init>(Ljava/security/KeyStore;)V

    .line 1558
    invoke-virtual {v0, v3}, Ljava/security/cert/PKIXParameters;->setRevocationEnabled(Z)V

    move-object p0, v0

    .line 1560
    :goto_36
    invoke-virtual {v1, p1, p0}, Ljava/security/cert/CertPathValidator;->validate(Ljava/security/cert/CertPath;Ljava/security/cert/CertPathParameters;)Ljava/security/cert/CertPathValidatorResult;

    return-void
.end method


# virtual methods
.method public addOrUpdateProvider(Landroid/net/wifi/hotspot2/PasspointConfiguration;ILjava/lang/String;ZZZ)Z
    .registers 23

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move/from16 v8, p2

    move-object/from16 v9, p3

    move/from16 v0, p5

    move/from16 v13, p6

    .line 488
    iget-object v2, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiMetrics;->incrementNumPasspointProviderInstallation()V

    .line 489
    const-string v14, "PasspointManager"

    const/4 v15, 0x0

    if-nez v3, :cond_1c

    .line 490
    const-string v0, "Configuration not provided"

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v15

    .line 493
    :cond_1c
    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->validate()Z

    move-result v2

    if-nez v2, :cond_28

    .line 494
    const-string v0, "Invalid configuration"

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v15

    :cond_28
    if-nez p4, :cond_34

    if-eqz v0, :cond_2e

    if-eqz v13, :cond_34

    .line 498
    :cond_2e
    const-string v0, "Set isTrusted to false on a non suggestion passpoint is not allowed"

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v15

    .line 501
    :cond_34
    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getServiceFriendlyNames()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_42

    if-eqz p4, :cond_42

    .line 502
    const-string v0, "Passpoint from suggestion should not have ServiceFriendlyNames"

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v15

    .line 505
    :cond_42
    iget-object v2, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v2, v8}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToCurrentUserOrDeviceOwner(I)Z

    move-result v2

    if-nez v2, :cond_61

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UID "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " not visible to the current user"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v15

    .line 509
    :cond_61
    invoke-direct {v1, v9}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getPasspointProviderWithPackage(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-boolean v4, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mIsLowMemory:Z

    .line 510
    invoke-static {v4}, Landroid/net/wifi/WifiManager;->getMaxNumberOfNetworkSuggestionsPerApp(Z)I

    move-result v4

    if-lt v2, v4, :cond_88

    .line 511
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "packageName "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " has too many passpoint with exceed the limitation"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v15

    .line 516
    :cond_88
    iget-object v2, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->tryUpdateCarrierIdForPasspoint(Landroid/net/wifi/hotspot2/PasspointConfiguration;)Z

    .line 521
    iget-object v2, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mObjectFactory:Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;

    iget-object v4, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    iget-object v5, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-wide v6, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviderIndex:J

    const-wide/16 v10, 0x1

    add-long/2addr v10, v6

    iput-wide v10, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviderIndex:J

    iget-object v11, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mClock:Lcom/android/server/wifi/Clock;

    const/4 v12, -0x2

    move/from16 v10, p4

    invoke-virtual/range {v2 .. v12}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->makePasspointProvider(Landroid/net/wifi/hotspot2/PasspointConfiguration;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;JILjava/lang/String;ZLcom/android/server/wifi/Clock;I)Lcom/android/server/wifi/hotspot2/PasspointProvider;

    move-result-object v2

    .line 524
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setTrusted(Z)V

    .line 525
    invoke-virtual {v2, v13}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setRestricted(Z)V

    .line 531
    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getUserCredential()Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    move-result-object v0

    const/4 v3, 0x1

    if-nez v0, :cond_be

    .line 532
    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getCertCredential()Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;

    move-result-object v0

    if-eqz v0, :cond_d9

    .line 533
    :cond_be
    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getCaCertificates()[Ljava/security/cert/X509Certificate;

    move-result-object v0

    if-nez v0, :cond_cb

    move v4, v3

    move v0, v15

    goto :goto_e8

    .line 538
    :cond_cb
    :try_start_cb
    array-length v4, v0

    move v5, v15

    :goto_cd
    if-ge v5, v4, :cond_d9

    aget-object v6, v0, v5

    .line 539
    invoke-direct {v1, v6}, Lcom/android/server/wifi/hotspot2/PasspointManager;->verifyCaCert(Ljava/security/cert/X509Certificate;)V
    :try_end_d4
    .catch Ljava/security/cert/CertPathValidatorException; {:try_start_cb .. :try_end_d4} :catch_d7
    .catch Ljava/lang/Exception; {:try_start_cb .. :try_end_d4} :catch_d9

    add-int/lit8 v5, v5, 0x1

    goto :goto_cd

    :catch_d7
    move-exception v0

    goto :goto_dc

    :catch_d9
    :cond_d9
    move v0, v15

    move v4, v0

    goto :goto_e8

    .line 543
    :goto_dc
    invoke-virtual {v0}, Ljava/security/cert/CertPathValidatorException;->getReason()Ljava/security/cert/CertPathValidatorException$Reason;

    move-result-object v0

    sget-object v4, Ljava/security/cert/PKIXReason;->NO_TRUST_ANCHOR:Ljava/security/cert/PKIXReason;

    if-ne v0, v4, :cond_e6

    move v0, v3

    goto :goto_e7

    :cond_e6
    move v0, v15

    :goto_e7
    move v4, v15

    .line 551
    :goto_e8
    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionExpirationTimeMillis()J

    move-result-wide v5

    const-wide/high16 v11, -0x8000000000000000L

    cmp-long v5, v5, v11

    if-eqz v5, :cond_f4

    move v5, v3

    goto :goto_f5

    :cond_f4
    move v5, v15

    .line 555
    :goto_f5
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->installCertsAndKeys()Z

    move-result v6

    if-nez v6, :cond_101

    .line 556
    const-string v0, "Failed to install certificates and keys to keystore"

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v15

    .line 561
    :cond_101
    iget-object v6, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_187

    .line 562
    iget-object v6, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-eqz v10, :cond_129

    .line 566
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_129

    .line 567
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->uninstallCertsAndKeys()V

    return v15

    .line 570
    :cond_129
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "Replacing configuration for FQDN: "

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v11

    invoke-virtual {v11}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " and unique ID: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 571
    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 570
    invoke-static {v14, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->uninstallCertsAndKeys()V

    .line 573
    iget-object v7, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v7, v11}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 575
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConnectChoice()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConnectChoiceRssi()I

    move-result v11

    invoke-virtual {v2, v7, v11}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setUserConnectChoice(Ljava/lang/String;I)V

    .line 576
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setAnonymousIdentity(Ljava/lang/String;)V

    .line 578
    invoke-virtual {v6, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_180

    .line 579
    iget-object v6, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 580
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getWifiConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v7

    .line 579
    invoke-virtual {v6, v7}, Lcom/android/server/wifi/WifiConfigManager;->removePasspointConfiguredNetwork(Ljava/lang/String;)Z

    goto :goto_187

    .line 584
    :cond_180
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getWifiConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object v6

    .line 583
    invoke-direct {v1, v6, v8, v9, v10}, Lcom/android/server/wifi/hotspot2/PasspointManager;->updateWifiConfigInWcmIfPresent(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)V

    .line 587
    :cond_187
    :goto_187
    iget-boolean v6, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mVerboseLoggingEnabled:Z

    invoke-virtual {v2, v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->enableVerboseLogging(Z)V

    .line 588
    iget-object v6, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v10, :cond_19c

    .line 591
    iget-object v6, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v6}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    :cond_19c
    if-nez v10, :cond_1ab

    .line 593
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getPackageName()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_1ab

    .line 594
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v8}, Lcom/android/server/wifi/hotspot2/PasspointManager;->startTrackingAppOpsChange(Ljava/lang/String;I)V

    .line 596
    :cond_1ab
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "Added/updated Passpoint configuration for FQDN: "

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 597
    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " with unique ID: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " by UID: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 596
    invoke-static {v14, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v4, :cond_1df

    .line 600
    iget-object v2, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiMetrics;->incrementNumPasspointProviderWithNoRootCa()V

    :cond_1df
    if-eqz v0, :cond_1e6

    .line 603
    iget-object v0, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumPasspointProviderWithSelfSignedRootCa()V

    :cond_1e6
    if-eqz v5, :cond_1ed

    .line 606
    iget-object v0, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumPasspointProviderWithSubscriptionExpiration()V

    .line 608
    :cond_1ed
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_1fe

    invoke-virtual/range {p1 .. p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getDecoratedIdentityPrefix()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1fe

    .line 609
    iget-object v0, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementTotalNumberOfPasspointProfilesWithDecoratedIdentity()V

    .line 611
    :cond_1fe
    iget-object v0, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumPasspointProviderInstallSuccess()V

    .line 612
    iget-object v0, v1, Lcom/android/server/wifi/hotspot2/PasspointManager;->mPasspointNetworkNominateHelper:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

    if-eqz v0, :cond_20a

    .line 613
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->refreshWifiConfigsForProviders()V

    :cond_20a
    return v3
.end method

.method public clearAnqpRequestsAndFlushCache()V
    .registers 2

    .line 1512
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpRequestManager:Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->clear()V

    .line 1513
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpCache:Lcom/android/server/wifi/hotspot2/AnqpCache;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/AnqpCache;->flush()V

    .line 1514
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public dump(Ljava/io/PrintWriter;Z)V
    .registers 7

    .line 1345
    const-string v0, "PasspointManager - Providers End ---"

    const-string v1, "PasspointManager - Providers Begin ---"

    if-eqz p2, :cond_10f

    .line 1346
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1347
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_10b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 1348
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ProviderId:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getProviderId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1349
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PackageName:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1350
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object p2

    .line 1351
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CarrierId:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCarrierId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1352
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SubscriptionId:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getSubscriptionId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1353
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FQDN:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1354
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Realm:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/pps/Credential;->getRealm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1356
    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/Credential;->getSimCredential()Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object v1

    if-eqz v1, :cond_c8

    .line 1358
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SimCredential:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1361
    :cond_c8
    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/Credential;->getUserCredential()Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;

    move-result-object v1

    if-eqz v1, :cond_e7

    .line 1363
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "UserCredential:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/pps/Credential$UserCredential;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1366
    :cond_e7
    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/Credential;->getCertCredential()Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;

    move-result-object p2

    if-eqz p2, :cond_106

    .line 1368
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CertificateCredential:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/hotspot2/pps/Credential$CertificateCredential;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1370
    :cond_106
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    goto/16 :goto_13

    .line 1372
    :cond_10b
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1375
    :cond_10f
    const-string p2, "Dump of PasspointManager"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1376
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "mEnabled: "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mEnabled:Z

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1377
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1378
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_134
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_148

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1379
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_134

    .line 1381
    :cond_148
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1382
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "PasspointManager - Next provider ID to be assigned "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviderIndex:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1383
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpCache:Lcom/android/server/wifi/hotspot2/AnqpCache;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/hotspot2/AnqpCache;->dump(Ljava/io/PrintWriter;)V

    .line 1384
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpRequestManager:Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->dump(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public enableAutojoin(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 13

    const/4 v0, 0x0

    if-nez p1, :cond_6

    if-nez p2, :cond_6

    return v0

    :cond_6
    const/16 v1, 0x8

    const/4 v2, 0x7

    const/4 v3, 0x1

    if-eqz p1, :cond_49

    .line 723
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-nez p1, :cond_1e

    .line 725
    const-string p0, "PasspointManager"

    const-string p1, "Config doesn\'t exist"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 728
    :cond_1e
    invoke-virtual {p1, p3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setAutojoinEnabled(Z)Z

    move-result p2

    if-eqz p2, :cond_43

    .line 729
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    if-eqz p3, :cond_29

    move v1, v2

    .line 732
    :cond_29
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isFromSuggestion()Z

    move-result p3

    .line 729
    invoke-virtual {p2, v1, p3, v3}, Lcom/android/server/wifi/WifiMetrics;->logUserActionEvent(IZZ)V

    .line 734
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getWifiConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object p2

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getCreatorUid()I

    move-result p3

    .line 735
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isFromSuggestion()Z

    move-result p1

    .line 734
    invoke-direct {p0, p2, p3, v0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->updateWifiConfigInWcmIfPresent(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)V

    .line 738
    :cond_43
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return v3

    .line 742
    :cond_49
    new-instance p1, Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-direct {p1, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 746
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v0

    :cond_59
    :goto_59
    if-ge v5, v4, :cond_9e

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 747
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_59

    .line 748
    invoke-virtual {v6, p3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setAutojoinEnabled(Z)Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 749
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    if-eqz p3, :cond_81

    move v7, v2

    goto :goto_82

    :cond_81
    move v7, v1

    .line 752
    :goto_82
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isFromSuggestion()Z

    move-result v8

    .line 749
    invoke-virtual {v0, v7, v8, v3}, Lcom/android/server/wifi/WifiMetrics;->logUserActionEvent(IZZ)V

    .line 754
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getWifiConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 755
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getCreatorUid()I

    move-result v7

    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 756
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isFromSuggestion()Z

    move-result v6

    .line 754
    invoke-direct {p0, v0, v7, v8, v6}, Lcom/android/server/wifi/hotspot2/PasspointManager;->updateWifiConfigInWcmIfPresent(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)V

    :cond_9c
    move v0, v3

    goto :goto_59

    :cond_9e
    if-eqz v0, :cond_a5

    .line 762
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    :cond_a5
    return v0
.end method

.method public enableMacRandomization(Ljava/lang/String;Z)Z
    .registers 11

    .line 774
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 778
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :cond_11
    :goto_11
    if-ge v3, v1, :cond_51

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 779
    invoke-virtual {v4}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 780
    invoke-virtual {v4, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setMacRandomizationEnabled(Z)Z

    move-result v2

    const/4 v5, 0x1

    if-eqz v2, :cond_4f

    .line 782
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    if-eqz p2, :cond_3a

    const/4 v6, 0x5

    goto :goto_3b

    :cond_3a
    const/4 v6, 0x6

    .line 785
    :goto_3b
    invoke-virtual {v4}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isFromSuggestion()Z

    move-result v7

    .line 782
    invoke-virtual {v2, v6, v7, v5}, Lcom/android/server/wifi/WifiMetrics;->logUserActionEvent(IZZ)V

    .line 786
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 787
    invoke-virtual {v4}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getWifiConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    .line 786
    invoke-virtual {v2, v4}, Lcom/android/server/wifi/WifiConfigManager;->removePasspointConfiguredNetwork(Ljava/lang/String;)Z

    :cond_4f
    move v2, v5

    goto :goto_11

    :cond_51
    if-eqz v2, :cond_58

    .line 793
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    :cond_58
    return v2
.end method

.method public enableVerboseLogging(Z)V
    .registers 3

    .line 434
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mVerboseLoggingEnabled:Z

    .line 435
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mPasspointProvisioner:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->enableVerboseLogging(Z)V

    .line 436
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 437
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->enableVerboseLogging(Z)V

    goto :goto_11

    :cond_21
    return-void
.end method

.method public getANQPElements(Landroid/net/wifi/ScanResult;)Ljava/util/Map;
    .registers 10

    .line 1049
    iget-object v0, p1, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    .line 1050
    invoke-static {v0}, Lcom/android/server/wifi/util/InformationElementUtil;->getHS2VendorSpecificIE([Landroid/net/wifi/ScanResult$InformationElement;)Lcom/android/server/wifi/util/InformationElementUtil$Vsa;

    move-result-object v0

    .line 1055
    :try_start_6
    iget-object v1, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/Utils;->parseMac(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_c} :catch_29

    .line 1060
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpCache:Lcom/android/server/wifi/hotspot2/AnqpCache;

    iget-object v2, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    iget-wide v5, p1, Landroid/net/wifi/ScanResult;->hessid:J

    iget v7, v0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->anqpDomainID:I

    invoke-static/range {v2 .. v7}, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->buildKey(Ljava/lang/String;JJI)Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/AnqpCache;->getEntry(Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;)Lcom/android/server/wifi/hotspot2/ANQPData;

    move-result-object p0

    if-eqz p0, :cond_23

    .line 1063
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/ANQPData;->getElements()Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 1065
    :cond_23
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0

    .line 1057
    :catch_29
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid BSSID provided in the scan result: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PasspointManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1058
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0
.end method

.method public getAllMatchedProviders(Landroid/net/wifi/ScanResult;)Ljava/util/List;
    .registers 3

    const/4 v0, 0x1

    .line 900
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getAllMatchedProviders(Landroid/net/wifi/ScanResult;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getAllMatchingPasspointProfilesForScanResults(Ljava/util/List;)Ljava/util/Map;
    .registers 8

    if-nez p1, :cond_f

    .line 1079
    const-string p0, "PasspointManager"

    const-string p1, "Attempt to get matching config for a null ScanResults"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1080
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0

    .line 1082
    :cond_f
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1084
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_18
    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/ScanResult;

    .line 1085
    invoke-virtual {v1}, Landroid/net/wifi/ScanResult;->isPasspointNetwork()Z

    move-result v2

    if-nez v2, :cond_2b

    goto :goto_18

    .line 1086
    :cond_2b
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getAllMatchedProviders(Landroid/net/wifi/ScanResult;)Ljava/util/List;

    move-result-object v2

    .line 1088
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_33
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    .line 1089
    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getWifiConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    .line 1091
    iget-boolean v4, v3, Landroid/net/wifi/WifiConfiguration;->isHomeProviderNetwork:Z

    xor-int/lit8 v4, v4, 0x1

    .line 1095
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda2;

    invoke-direct {v5}, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v0, v3, v5}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 1098
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda3;

    invoke-direct {v5}, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda3;-><init>()V

    .line 1097
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 1099
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_33

    :cond_6d
    return-object v0
.end method

.method public getMatchingOsuProviders(Ljava/util/List;)Ljava/util/Map;
    .registers 13

    if-nez p1, :cond_f

    .line 1118
    const-string p0, "PasspointManager"

    const-string p1, "Attempt to retrieve OSU providers for a null ScanResult"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1119
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0

    .line 1122
    :cond_f
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1123
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_18
    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_80

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/ScanResult;

    .line 1124
    invoke-virtual {v1}, Landroid/net/wifi/ScanResult;->isPasspointNetwork()Z

    move-result v2

    if-nez v2, :cond_2b

    goto :goto_18

    .line 1127
    :cond_2b
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getANQPElements(Landroid/net/wifi/ScanResult;)Ljava/util/Map;

    move-result-object v2

    .line 1128
    sget-object v3, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSOSUProviders:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_38

    goto :goto_18

    .line 1132
    :cond_38
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;

    .line 1134
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->getProviders()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_46
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;

    .line 1138
    new-instance v4, Landroid/net/wifi/hotspot2/OsuProvider;

    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getFriendlyNames()Ljava/util/Map;

    move-result-object v6

    .line 1139
    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getServiceDescription()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getServerUri()Landroid/net/Uri;

    move-result-object v8

    .line 1140
    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getNetworkAccessIdentifier()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/anqp/OsuProviderInfo;->getMethodList()Ljava/util/List;

    move-result-object v10

    const/4 v5, 0x0

    invoke-direct/range {v4 .. v10}, Landroid/net/wifi/hotspot2/OsuProvider;-><init>(Landroid/net/wifi/WifiSsid;Ljava/util/Map;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/util/List;)V

    .line 1141
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-nez v3, :cond_7c

    .line 1143
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1144
    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1146
    :cond_7c
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_46

    :cond_80
    return-object v0
.end method

.method public getMatchingPasspointConfigsForOsuProviders(Ljava/util/List;)Ljava/util/Map;
    .registers 10

    .line 1163
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1165
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_73

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/hotspot2/OsuProvider;

    .line 1166
    invoke-virtual {v1}, Landroid/net/wifi/hotspot2/OsuProvider;->getFriendlyNameList()Ljava/util/Map;

    move-result-object v2

    if-nez v2, :cond_1c

    goto :goto_9

    .line 1168
    :cond_1c
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_26
    :goto_26
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 1169
    invoke-virtual {v4}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v4

    .line 1171
    invoke-virtual {v4}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getServiceFriendlyNames()Ljava/util/Map;

    move-result-object v5

    if-nez v5, :cond_3d

    goto :goto_26

    .line 1174
    :cond_3d
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_45
    :goto_45
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_26

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 1175
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 1176
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_60

    goto :goto_45

    .line 1178
    :cond_60
    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_69

    goto :goto_45

    .line 1180
    :cond_69
    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_45

    .line 1181
    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_26

    :cond_73
    return-object v0
.end method

.method public getMatchingScanResults(Landroid/net/wifi/hotspot2/PasspointConfiguration;Ljava/util/List;)Ljava/util/List;
    .registers 14

    .line 1483
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mObjectFactory:Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object v9, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mClock:Lcom/android/server/wifi/Clock;

    const/4 v10, 0x0

    const/4 v2, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/wifi/hotspot2/PasspointObjectFactory;->makePasspointProvider(Landroid/net/wifi/hotspot2/PasspointConfiguration;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;JILjava/lang/String;ZLcom/android/server/wifi/Clock;I)Lcom/android/server/wifi/hotspot2/PasspointProvider;

    move-result-object p1

    .line 1485
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1486
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1b
    :goto_1b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_41

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/ScanResult;

    .line 1487
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getANQPElements(Landroid/net/wifi/ScanResult;)Ljava/util/Map;

    move-result-object v2

    iget-object v3, v1, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    .line 1488
    invoke-static {v3}, Lcom/android/server/wifi/util/InformationElementUtil;->getRoamingConsortiumIE([Landroid/net/wifi/ScanResult$InformationElement;)Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;

    move-result-object v3

    .line 1487
    invoke-virtual {p1, v2, v3, v1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->match(Ljava/util/Map;Lcom/android/server/wifi/util/InformationElementUtil$RoamingConsortium;Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/hotspot2/PasspointMatch;

    move-result-object v2

    .line 1490
    sget-object v3, Lcom/android/server/wifi/hotspot2/PasspointMatch;->HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    if-eq v2, v3, :cond_3d

    sget-object v3, Lcom/android/server/wifi/hotspot2/PasspointMatch;->RoamingProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    if-ne v2, v3, :cond_1b

    .line 1492
    :cond_3d
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    :cond_41
    return-object v0
.end method

.method public getMostRecentSsidForProfile(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 1291
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 1293
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getMostRecentSsid()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getProviderConfigs(IZ)Ljava/util/List;
    .registers 6

    .line 836
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 837
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_f
    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 838
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-nez p2, :cond_29

    .line 839
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getCreatorUid()I

    move-result v2

    if-ne p1, v2, :cond_f

    .line 840
    :cond_29
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isFromSuggestion()Z

    move-result v2

    if-eqz v2, :cond_30

    goto :goto_f

    .line 843
    :cond_30
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_38
    return-object v0
.end method

.method public getSelectedRcoiForNetwork(Ljava/lang/String;Ljava/lang/String;)J
    .registers 6

    .line 1769
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_1f

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_1f

    .line 1770
    :cond_f
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-nez p0, :cond_1a

    return-wide v1

    .line 1772
    :cond_1a
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getAndRemoveMatchedRcoi(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0

    :cond_1f
    :goto_1f
    return-wide v1
.end method

.method public getVenueUrl(Landroid/net/wifi/ScanResult;)Ljava/net/URL;
    .registers 11

    .line 1598
    const-string v0, "PasspointManager"

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/server/wifi/hotspot2/Utils;->parseMac(Ljava/lang/String;)J

    move-result-wide v4
    :try_end_9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_9} :catch_d8

    .line 1603
    iget-object v2, p1, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    invoke-static {v2}, Lcom/android/server/wifi/util/InformationElementUtil;->getHS2VendorSpecificIE([Landroid/net/wifi/ScanResult$InformationElement;)Lcom/android/server/wifi/util/InformationElementUtil$Vsa;

    move-result-object v2

    .line 1605
    iget-object v3, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    iget-wide v6, p1, Landroid/net/wifi/ScanResult;->hessid:J

    iget v8, v2, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->anqpDomainID:I

    invoke-static/range {v3 .. v8}, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->buildKey(Ljava/lang/String;JJI)Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    move-result-object p1

    .line 1607
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpCache:Lcom/android/server/wifi/hotspot2/AnqpCache;

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/hotspot2/AnqpCache;->getEntry(Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;)Lcom/android/server/wifi/hotspot2/ANQPData;

    move-result-object p1

    if-nez p1, :cond_22

    return-object v1

    .line 1612
    :cond_22
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/ANQPData;->getElements()Ljava/util/Map;

    move-result-object v2

    sget-object v3, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPVenueUrl:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/hotspot2/anqp/VenueUrlElement;

    if-eqz v2, :cond_d7

    .line 1613
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/anqp/VenueUrlElement;->getVenueUrls()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3c

    goto/16 :goto_d7

    .line 1617
    :cond_3c
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/ANQPData;->getElements()Ljava/util/Map;

    move-result-object p1

    sget-object v3, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPVenueName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;

    if-eqz p1, :cond_d2

    .line 1619
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/anqp/VenueUrlElement;->getVenueUrls()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;->getNames()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-eq v3, v4, :cond_5e

    goto/16 :goto_d2

    .line 1626
    :cond_5e
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    .line 1629
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;->getNames()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v4, 0x1

    move v5, v4

    :goto_6c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_99

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/hotspot2/anqp/I18Name;

    .line 1630
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->getLanguage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_96

    .line 1631
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/anqp/VenueUrlElement;->getVenueUrls()Ljava/util/Map;

    move-result-object p1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/net/URL;

    goto :goto_99

    :cond_96
    add-int/lit8 v5, v5, 0x1

    goto :goto_6c

    :cond_99
    :goto_99
    if-nez v1, :cond_aa

    .line 1639
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/anqp/VenueUrlElement;->getVenueUrls()Ljava/util/Map;

    move-result-object p1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/net/URL;

    .line 1642
    :cond_aa
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_d1

    .line 1643
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Venue URL to display (language = "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "): "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_c5

    move-object p1, v1

    goto :goto_c7

    .line 1644
    :cond_c5
    const-string p1, "None"

    :goto_c7
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1643
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d1
    return-object v1

    .line 1620
    :cond_d2
    :goto_d2
    const-string p0, "Venue name list size mismatches the Venue URL list size"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d7
    :goto_d7
    return-object v1

    .line 1600
    :catch_d8
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid BSSID provided in the scan result: "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public getWifiConfigsForPasspointProfiles(Ljava/util/List;)Ljava/util/List;
    .registers 8

    .line 1206
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1207
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 1209
    :cond_b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1210
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 1212
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_93

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1213
    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-nez v2, :cond_31

    goto :goto_1a

    .line 1217
    :cond_31
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getWifiConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v3

    .line 1218
    iget-object v4, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 1219
    invoke-virtual {v4, v3}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    if-nez v4, :cond_4f

    if-nez v1, :cond_4f

    .line 1222
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mPasspointNetworkNominateHelper:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->refreshWifiConfigsForProviders()V

    .line 1224
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    const/4 v1, 0x1

    :cond_4f
    if-nez v4, :cond_59

    .line 1227
    const-string v2, "PasspointManager"

    const-string v3, "After refresh, still not in the WifiConfig, ignore"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1a

    .line 1232
    :cond_59
    invoke-virtual {v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isFromSuggestion()Z

    move-result v2

    if-eqz v2, :cond_6c

    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 1233
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiInjector;->getWifiNetworkSuggestionsManager()Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    move-result-object v2

    .line 1234
    invoke-virtual {v2, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isPasspointSuggestionSharedWithUser(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-nez v2, :cond_6c

    goto :goto_1a

    .line 1237
    :cond_6c
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/WifiConfigManager;->shouldUseNonPersistentRandomization(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_7e

    .line 1238
    const-string v2, "02:00:00:00:00:00"

    invoke-static {v2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/net/wifi/WifiConfiguration;->setRandomizedMacAddress(Landroid/net/MacAddress;)V

    goto :goto_8f

    .line 1240
    :cond_7e
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

    .line 1241
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getNetworkKey()Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x3f2

    .line 1240
    invoke-virtual {v2, v3, v5}, Lcom/android/server/wifi/MacAddressUtil;->calculatePersistentMacForSta(Ljava/lang/String;I)Landroid/net/MacAddress;

    move-result-object v2

    if-eqz v2, :cond_8f

    .line 1244
    invoke-virtual {v4, v2}, Landroid/net/wifi/WifiConfiguration;->setRandomizedMacAddress(Landroid/net/MacAddress;)V

    .line 1247
    :cond_8f
    :goto_8f
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_93
    return-object v0
.end method

.method public getWifiConfigsForPasspointProfiles(Z)Ljava/util/List;
    .registers 8

    .line 1263
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 1264
    :cond_b
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1265
    new-instance p0, Lcom/android/server/wifi/hotspot2/PasspointProvider$ConnectionTimeComparator;

    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider$ConnectionTimeComparator;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1267
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 1268
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_28
    :goto_28
    if-ge v2, v1, :cond_5b

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-eqz v3, :cond_28

    .line 1270
    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isFromSuggestion()Z

    move-result v4

    if-nez v4, :cond_28

    if-eqz p1, :cond_43

    .line 1271
    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getMostRecentSsid()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_43

    goto :goto_28

    .line 1274
    :cond_43
    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getWifiConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    .line 1275
    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getMostRecentSsid()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz v3, :cond_57

    .line 1277
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setHasEverConnected(Z)V

    .line 1279
    :cond_57
    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_28

    :cond_5b
    return-object p0
.end method

.method public handleBootCompleted()V
    .registers 2

    .line 1780
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiPasspointEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mEnabled:Z

    return-void
.end method

.method public handleDeauthImminentEvent(Lcom/android/server/wifi/hotspot2/WnmData;Landroid/net/wifi/WifiConfiguration;)V
    .registers 9

    if-eqz p1, :cond_22

    if-nez p2, :cond_5

    goto :goto_22

    .line 1660
    :cond_5
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/WnmData;->getBssid()J

    move-result-wide v2

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/WnmData;->isEss()Z

    move-result v4

    .line 1661
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/WnmData;->getDelay()I

    move-result v5

    move-object v0, p0

    .line 1660
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/hotspot2/PasspointManager;->blockProvider(Ljava/lang/String;JZI)V

    .line 1662
    iget-object p0, v0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/WnmData;->isEss()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiMetrics;->incrementPasspointDeauthImminentScope(Z)V

    :cond_22
    :goto_22
    return-void
.end method

.method public handleTermsAndConditionsEvent(Lcom/android/server/wifi/hotspot2/WnmData;Landroid/net/wifi/WifiConfiguration;)Ljava/net/URL;
    .registers 13

    .line 1711
    const-string v0, " from BSSID: "

    const-string v1, "PasspointManager"

    const/4 v2, 0x0

    if-eqz p1, :cond_a9

    if-eqz p2, :cond_a9

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v3

    if-nez v3, :cond_11

    goto/16 :goto_a9

    .line 1718
    :cond_11
    :try_start_11
    new-instance v3, Ljava/net/URL;

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/WnmData;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_1a
    .catch Ljava/net/MalformedURLException; {:try_start_11 .. :try_end_1a} :catch_76

    .line 1728
    invoke-virtual {v3}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v4

    const-string v5, "https"

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_56

    .line 1729
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Non-HTTPS Terms and Conditions URL rejected: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1730
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/WnmData;->getBssid()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1729
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1733
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/WnmData;->getBssid()J

    move-result-wide v5

    const/4 v7, 0x1

    const v8, 0x15180

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/android/server/wifi/hotspot2/PasspointManager;->blockProvider(Ljava/lang/String;JZI)V

    return-object v2

    .line 1737
    :cond_56
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Captive network, Terms and Conditions URL: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1738
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/WnmData;->getBssid()J

    move-result-wide p1

    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1737
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    :catch_76
    move-object v3, p0

    .line 1720
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v4, "Malformed Terms and Conditions URL: "

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/WnmData;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1721
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/WnmData;->getBssid()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1720
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1724
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/WnmData;->getBssid()J

    move-result-wide v6

    const/4 v8, 0x1

    const/16 v9, 0xe10

    move-object v4, v3

    invoke-direct/range {v4 .. v9}, Lcom/android/server/wifi/hotspot2/PasspointManager;->blockProvider(Ljava/lang/String;JZI)V

    :cond_a9
    :goto_a9
    return-object v2
.end method

.method public initializeProvisioner(Landroid/os/Looper;)V
    .registers 2

    .line 418
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mPasspointProvisioner:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->init(Landroid/os/Looper;)V

    return-void
.end method

.method public injectPKIXParameters(Ljava/security/cert/PKIXParameters;)V
    .registers 2

    .line 1526
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mInjectedPKIXParameters:Ljava/security/cert/PKIXParameters;

    return-void
.end method

.method public isProvidersListEmpty()Z
    .registers 1

    .line 1505
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public isWifiPasspointEnabled()Z
    .registers 1

    .line 1748
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mEnabled:Z

    return p0
.end method

.method public matchProvider(Landroid/net/wifi/ScanResult;)Ljava/util/List;
    .registers 3

    const/4 v0, 0x1

    .line 863
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->matchProvider(Landroid/net/wifi/ScanResult;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public matchProvider(Landroid/net/wifi/ScanResult;Z)Ljava/util/List;
    .registers 4

    .line 878
    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mEnabled:Z

    if-nez v0, :cond_7

    .line 879
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 881
    :cond_7
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getAllMatchedProviders(Landroid/net/wifi/ScanResult;Z)Ljava/util/List;

    move-result-object p2

    .line 883
    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/hotspot2/PasspointManager;)V

    invoke-interface {p2, v0}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 884
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 885
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_32

    .line 886
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "No service provider found for "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PasspointManager"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_32
    return-object p2
.end method

.method public notifyANQPDone(Lcom/android/server/wifi/hotspot2/AnqpEvent;)V
    .registers 2

    .line 1013
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mPasspointEventHandler:Lcom/android/server/wifi/hotspot2/PasspointEventHandler;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->notifyANQPDone(Lcom/android/server/wifi/hotspot2/AnqpEvent;)V

    return-void
.end method

.method public notifyIconDone(Lcom/android/server/wifi/hotspot2/IconEvent;)V
    .registers 2

    .line 1022
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mPasspointEventHandler:Lcom/android/server/wifi/hotspot2/PasspointEventHandler;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->notifyIconDone(Lcom/android/server/wifi/hotspot2/IconEvent;)V

    return-void
.end method

.method public onPasspointNetworkConnected(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 1304
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-nez p0, :cond_1e

    .line 1306
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Passpoint network connected without provider: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PasspointManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1309
    :cond_1e
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getHasEverConnected()Z

    move-result p1

    if-nez p1, :cond_28

    const/4 p1, 0x1

    .line 1311
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setHasEverConnected(Z)V

    .line 1313
    :cond_28
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setMostRecentSsid(Ljava/lang/String;)V

    .line 1314
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->updateMostRecentConnectionTime()V

    return-void
.end method

.method public queryPasspointIcon(JLjava/lang/String;)Z
    .registers 4

    .line 1037
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mPasspointEventHandler:Lcom/android/server/wifi/hotspot2/PasspointEventHandler;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->requestIcon(JLjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public receivedWnmFrame(Lcom/android/server/wifi/hotspot2/WnmData;)V
    .registers 2

    .line 1029
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mPasspointEventHandler:Lcom/android/server/wifi/hotspot2/PasspointEventHandler;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointEventHandler;->notifyWnmFrameReceived(Lcom/android/server/wifi/hotspot2/WnmData;)V

    return-void
.end method

.method public removePasspointProviderWithPackage(Ljava/lang/String;)V
    .registers 6

    .line 338
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->stopTrackingAppOpsChange(Ljava/lang/String;)V

    .line 339
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getPasspointProviderWithPackage(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 341
    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x3f2

    const/4 v3, 0x1

    .line 340
    invoke-virtual {p0, v2, v3, v0, v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->removeProvider(IZLjava/lang/String;Ljava/lang/String;)Z

    goto :goto_b

    :cond_27
    return-void
.end method

.method public removeProvider(IZLjava/lang/String;Ljava/lang/String;)Z
    .registers 12

    .line 666
    const-string v0, "PasspointManager"

    const/4 v1, 0x0

    if-nez p3, :cond_12

    if-nez p4, :cond_12

    .line 667
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumPasspointProviderUninstallation()V

    .line 668
    const-string p0, "Cannot remove provider, both FQDN and unique ID are null"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_12
    if-eqz p3, :cond_2e

    .line 674
    iget-object p4, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p4}, Lcom/android/server/wifi/WifiMetrics;->incrementNumPasspointProviderUninstallation()V

    .line 675
    iget-object p4, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {p4, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-nez p3, :cond_29

    .line 677
    const-string p0, "Config doesn\'t exist"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 680
    :cond_29
    invoke-direct {p0, p3, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->removeProviderInternal(Lcom/android/server/wifi/hotspot2/PasspointProvider;IZ)Z

    move-result p0

    return p0

    .line 684
    :cond_2e
    new-instance p3, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 687
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    move v2, v1

    move v3, v2

    move v4, v3

    :cond_40
    :goto_40
    if-ge v4, v0, :cond_6d

    invoke-virtual {p3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 688
    invoke-virtual {v5}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, p4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5d

    goto :goto_40

    .line 691
    :cond_5d
    iget-object v6, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v6}, Lcom/android/server/wifi/WifiMetrics;->incrementNumPasspointProviderUninstallation()V

    add-int/lit8 v2, v2, 0x1

    .line 693
    invoke-direct {p0, v5, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->removeProviderInternal(Lcom/android/server/wifi/hotspot2/PasspointProvider;IZ)Z

    move-result v5

    if-eqz v5, :cond_40

    add-int/lit8 v3, v3, 0x1

    goto :goto_40

    :cond_6d
    if-nez v2, :cond_74

    .line 701
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumPasspointProviderUninstallation()V

    :cond_74
    if-lez v3, :cond_78

    const/4 p0, 0x1

    return p0

    :cond_78
    return v1
.end method

.method public requestVenueUrlAnqpElement(Landroid/net/wifi/ScanResult;)V
    .registers 9

    .line 1571
    :try_start_0
    iget-object v0, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/Utils;->parseMac(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_6} :catch_1c

    .line 1576
    iget-object v0, p1, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    invoke-static {v0}, Lcom/android/server/wifi/util/InformationElementUtil;->getHS2VendorSpecificIE([Landroid/net/wifi/ScanResult$InformationElement;)Lcom/android/server/wifi/util/InformationElementUtil$Vsa;

    move-result-object v0

    .line 1578
    iget-object v1, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    iget-wide v4, p1, Landroid/net/wifi/ScanResult;->hessid:J

    iget v6, v0, Lcom/android/server/wifi/util/InformationElementUtil$Vsa;->anqpDomainID:I

    invoke-static/range {v1 .. v6}, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->buildKey(Ljava/lang/String;JJI)Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    move-result-object p1

    .line 1583
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpRequestManager:Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

    invoke-virtual {p0, v2, v3, p1}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->requestVenueUrlAnqpElement(JLcom/android/server/wifi/hotspot2/ANQPNetworkKey;)Z

    return-void

    .line 1573
    :catch_1c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid BSSID provided in the scan result: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PasspointManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public resetSimPasspointNetwork()V
    .registers 3

    .line 1698
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda7;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 1699
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return-void
.end method

.method public setAnonymousIdentity(Landroid/net/wifi/WifiConfiguration;)V
    .registers 4

    .line 1684
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_23

    .line 1687
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    if-eqz v0, :cond_23

    .line 1689
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setAnonymousIdentity(Ljava/lang/String;)V

    .line 1690
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    :cond_23
    :goto_23
    return-void
.end method

.method public setMeteredOverride(Ljava/lang/String;I)Z
    .registers 10

    .line 805
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 809
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :cond_11
    :goto_11
    if-ge v3, v1, :cond_43

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 810
    invoke-virtual {v4}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getHomeSp()Landroid/net/wifi/hotspot2/pps/HomeSp;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/hotspot2/pps/HomeSp;->getFqdn()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 811
    invoke-virtual {v4, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setMeteredOverride(I)Z

    move-result v2

    const/4 v5, 0x1

    if-eqz v2, :cond_41

    .line 812
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 813
    invoke-static {p2}, Lcom/android/server/wifi/WifiMetrics;->convertMeteredOverrideEnumToUserActionEventType(I)I

    move-result v6

    .line 815
    invoke-virtual {v4}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isFromSuggestion()Z

    move-result v4

    .line 812
    invoke-virtual {v2, v6, v4, v5}, Lcom/android/server/wifi/WifiMetrics;->logUserActionEvent(IZZ)V

    :cond_41
    move v2, v5

    goto :goto_11

    :cond_43
    if-eqz v2, :cond_4a

    .line 821
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    :cond_4a
    return v2
.end method

.method public setPasspointNetworkNominateHelper(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;)V
    .registers 2

    .line 426
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mPasspointNetworkNominateHelper:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

    return-void
.end method

.method public setUseInjectedPKIX(Z)V
    .registers 2

    .line 1534
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mUseInjectedPKIX:Z

    return-void
.end method

.method public setWifiPasspointEnabled(Z)V
    .registers 3

    .line 1755
    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mEnabled:Z

    if-eq p1, v0, :cond_e

    .line 1756
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->clearAnqpRequestsAndFlushCache()V

    .line 1757
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mEnabled:Z

    .line 1758
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiSettingsStore;->handleWifiPasspointEnabled(Z)V

    :cond_e
    return-void
.end method

.method public startSubscriptionProvisioning(ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Z
    .registers 4

    .line 1447
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mPasspointProvisioner:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->startSubscriptionProvisioning(ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Z

    move-result p0

    return p0
.end method

.method public sweepCache()V
    .registers 1

    .line 1004
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mAnqpCache:Lcom/android/server/wifi/hotspot2/AnqpCache;

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/AnqpCache;->sweep()V

    return-void
.end method

.method public updateMetrics()V
    .registers 5

    .line 1323
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    .line 1325
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_11
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1326
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    invoke-virtual {v3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getHasEverConnected()Z

    move-result v3

    if-eqz v3, :cond_11

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 1330
    :cond_2c
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mProviders:Ljava/util/Map;

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/WifiMetrics;->updateSavedPasspointProfilesInfo(Ljava/util/Map;)V

    .line 1331
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0, v0, v2}, Lcom/android/server/wifi/WifiMetrics;->updateSavedPasspointProfiles(II)V

    return-void
.end method
