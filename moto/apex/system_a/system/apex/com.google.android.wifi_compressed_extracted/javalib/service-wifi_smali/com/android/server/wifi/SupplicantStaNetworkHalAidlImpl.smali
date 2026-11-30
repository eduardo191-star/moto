.class public Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;
.super Ljava/lang/Object;
.source "SupplicantStaNetworkHalAidlImpl.java"


# static fields
.field private static final GSM_AUTH_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

.field public static final ID_STRING_KEY_CONFIG_KEY:Ljava/lang/String; = "configKey"

.field public static final ID_STRING_KEY_CREATOR_UID:Ljava/lang/String; = "creatorUid"

.field public static final ID_STRING_KEY_FQDN:Ljava/lang/String; = "fqdn"

.field private static final UMTS_AUTH_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

.field private static final UMTS_AUTS_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private mAdvanceKeyMgmtFeatures:Ljava/util/BitSet;

.field private mBssid:[B

.field private final mContext:Landroid/content/Context;

.field private mEapAltSubjectMatch:Ljava/lang/String;

.field private mEapAnonymousIdentity:[B

.field private mEapCACert:Ljava/lang/String;

.field private mEapCAPath:Ljava/lang/String;

.field private mEapClientCert:Ljava/lang/String;

.field private mEapDomainSuffixMatch:Ljava/lang/String;

.field private mEapEngine:Z

.field private mEapEngineID:Ljava/lang/String;

.field private mEapIdentity:[B

.field private mEapMethod:I

.field private mEapPassword:[B

.field private mEapPhase2Method:I

.field private mEapPrivateKeyId:Ljava/lang/String;

.field private mEapSubjectMatch:Ljava/lang/String;

.field private mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

.field private mISupplicantStaNetworkCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;

.field private mIdStr:Ljava/lang/String;

.field private final mIfaceName:Ljava/lang/String;

.field private mKeyMgmtMask:I

.field private final mLock:Ljava/lang/Object;

.field private mNetworkId:I

.field private mOcsp:I

.field private mPsk:[B

.field private mPskPassphrase:Ljava/lang/String;

.field private mRequirePmf:Z

.field private mScanSsid:Z

.field private mServiceVersion:I

.field private mSsid:[B

.field private mVerboseLoggingEnabled:Z

.field private mWapiCertSuite:Ljava/lang/String;

.field private mWepKey:[B

.field private mWepTxKeyIdx:I

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

.field private mWpaDriverFeatures:Ljava/util/BitSet;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 96
    const-string v0, ":([0-9a-fA-F]+):([0-9a-fA-F]+)"

    .line 97
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->GSM_AUTH_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

    .line 102
    const-string v0, "^:([0-9a-fA-F]+):([0-9a-fA-F]+):([0-9a-fA-F]+)$"

    .line 103
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->UMTS_AUTH_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

    .line 108
    const-string v0, "^:([0-9a-fA-F]+)$"

    .line 109
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->UMTS_AUTS_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(ILcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;Ljava/lang/String;Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/WifiGlobals;Ljava/util/BitSet;Ljava/util/BitSet;)V
    .registers 10

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 120
    iput-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mVerboseLoggingEnabled:Z

    .line 163
    iput p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mServiceVersion:I

    .line 164
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    .line 165
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mContext:Landroid/content/Context;

    .line 166
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 167
    iput-object p5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 168
    iput-object p6, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 169
    iput-object p7, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mAdvanceKeyMgmtFeatures:Ljava/util/BitSet;

    .line 170
    iput-object p8, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWpaDriverFeatures:Ljava/util/BitSet;

    return-void
.end method

.method private addFastTransitionFlags(Ljava/util/BitSet;)Ljava/util/BitSet;
    .registers 4

    .line 3537
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3538
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f020081

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-nez p0, :cond_16

    .line 3540
    monitor-exit v0

    return-object p1

    :catchall_14
    move-exception p0

    goto :goto_34

    .line 3542
    :cond_16
    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/BitSet;

    const/4 v1, 0x1

    .line 3543
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-eqz v1, :cond_27

    const/4 v1, 0x6

    .line 3544
    invoke-virtual {p0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_27
    const/4 v1, 0x2

    .line 3546
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    if-eqz p1, :cond_32

    const/4 p1, 0x7

    .line 3547
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    .line 3549
    :cond_32
    monitor-exit v0

    return-object p0

    .line 3550
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_14

    throw p0
.end method

.method private addPskSaeUpgradableTypeFlagsIfSupported(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;)Ljava/util/BitSet;
    .registers 6

    .line 3598
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x2

    .line 3599
    :try_start_4
    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_45

    .line 3600
    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_45

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 3601
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x40

    if-ne v1, v2, :cond_2b

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    const-string v1, "[0-9A-Fa-f]{64}"

    .line 3602
    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_45

    goto :goto_2b

    :catchall_29
    move-exception p0

    goto :goto_47

    :cond_2b
    :goto_2b
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 3603
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeUpgradeOffloadEnabled()Z

    move-result p0

    if-nez p0, :cond_34

    goto :goto_45

    .line 3607
    :cond_34
    invoke-virtual {p2}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/BitSet;

    const/4 p1, 0x1

    .line 3608
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    const/16 p1, 0x8

    .line 3609
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    .line 3610
    monitor-exit v0

    return-object p0

    .line 3604
    :cond_45
    :goto_45
    monitor-exit v0

    return-object p2

    .line 3611
    :goto_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_4 .. :try_end_48} :catchall_29

    throw p0
.end method

.method private addSha256KeyMgmtFlags(Ljava/util/BitSet;)Ljava/util/BitSet;
    .registers 4

    .line 3569
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 3570
    :try_start_3
    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/BitSet;

    const/4 v1, 0x1

    .line 3571
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-eqz v1, :cond_18

    const/16 v1, 0xb

    .line 3572
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    goto :goto_18

    :catchall_16
    move-exception p1

    goto :goto_26

    :cond_18
    :goto_18
    const/4 v1, 0x2

    .line 3574
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    if-eqz p1, :cond_24

    const/16 p1, 0xc

    .line 3575
    invoke-virtual {v0, p1}, Ljava/util/BitSet;->set(I)V

    .line 3577
    :cond_24
    monitor-exit p0

    return-object v0

    .line 3578
    :goto_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_16

    throw p1
.end method

.method private checkStaNetworkAndLogFailure(Ljava/lang/String;)Z
    .registers 5

    .line 3509
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3510
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    if-nez p0, :cond_24

    .line 3511
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", ISupplicantStaNetwork is null"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 3512
    monitor-exit v1

    return p0

    :catchall_22
    move-exception p0

    goto :goto_27

    :cond_24
    const/4 p0, 0x1

    .line 3514
    monitor-exit v1

    return p0

    .line 3515
    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_22

    throw p0
.end method

.method public static createNetworkExtra(Ljava/util/Map;)Ljava/lang/String;
    .registers 5

    .line 3634
    const-string v0, "Unable to serialize networkExtra: "

    const-string v1, "SupplicantStaNetworkHalAidlImpl"

    const/4 v2, 0x0

    :try_start_5
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v3, "UTF-8"

    invoke-static {p0, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_14} :catch_17
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_5 .. :try_end_14} :catch_15

    return-object p0

    :catch_15
    move-exception p0

    goto :goto_19

    :catch_17
    move-exception p0

    goto :goto_2d

    .line 3639
    :goto_19
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 3636
    :goto_2d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method private disableEht()Z
    .registers 5

    .line 1331
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1333
    :try_start_3
    const-string v1, "disableEht"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1334
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_39

    :cond_10
    const/4 v1, 0x3

    .line 1337
    :try_start_11
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->isServiceVersionIsAtLeast(I)Z

    move-result v1
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_15} :catch_2a
    .catch Landroid/os/ServiceSpecificException; {:try_start_11 .. :try_end_15} :catch_28
    .catchall {:try_start_11 .. :try_end_15} :catchall_e

    if-nez v1, :cond_19

    .line 1338
    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_e

    return v2

    .line 1340
    :cond_19
    :try_start_19
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->disableEht()V

    .line 1341
    const-string v1, "SupplicantStaNetworkHalAidlImpl"

    const-string v3, "Successfully disabled EHT"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_25} :catch_2a
    .catch Landroid/os/ServiceSpecificException; {:try_start_19 .. :try_end_25} :catch_28
    .catchall {:try_start_19 .. :try_end_25} :catchall_e

    const/4 p0, 0x1

    .line 1342
    :try_start_26
    monitor-exit v0

    return p0

    :catch_28
    move-exception v1

    goto :goto_2c

    :catch_2a
    move-exception v1

    goto :goto_32

    .line 1346
    :goto_2c
    const-string v3, "disableEht"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_37

    .line 1344
    :goto_32
    const-string v3, "disableEht"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1348
    :goto_37
    monitor-exit v0

    return v2

    .line 1349
    :goto_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_26 .. :try_end_3a} :catchall_e

    throw p0
.end method

.method private enableStrictConservativePeerMode()Z
    .registers 5

    .line 3776
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3778
    :try_start_3
    const-string v1, "setStrictConservativePeerMode"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3779
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_34

    .line 3783
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getInterfaceVersion()I

    move-result v1
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_25
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_23
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    const/4 v3, 0x2

    if-ge v1, v3, :cond_1b

    .line 3784
    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_e

    return v2

    .line 3786
    :cond_1b
    :try_start_1b
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    const/4 v3, 0x1

    invoke-interface {v1, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setStrictConservativePeerMode(Z)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_21} :catch_25
    .catch Landroid/os/ServiceSpecificException; {:try_start_1b .. :try_end_21} :catch_23
    .catchall {:try_start_1b .. :try_end_21} :catchall_e

    .line 3787
    :try_start_21
    monitor-exit v0

    return v3

    :catch_23
    move-exception v1

    goto :goto_27

    :catch_25
    move-exception v1

    goto :goto_2d

    .line 3791
    :goto_27
    const-string v3, "setStrictConservativePeerMode"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_32

    .line 3789
    :goto_2d
    const-string v3, "setStrictConservativePeerMode"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3793
    :goto_32
    monitor-exit v0

    return v2

    .line 3794
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_21 .. :try_end_35} :catchall_e

    throw p0
.end method

.method private enableSuiteBEapOpenSslCiphers()Z
    .registers 5

    .line 1544
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1546
    :try_start_3
    const-string v1, "setEapOpenSslCiphers"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1547
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1550
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->enableSuiteBEapOpenSslCiphers()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1551
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v1

    goto :goto_1c

    :catch_1a
    move-exception v1

    goto :goto_22

    .line 1555
    :goto_1c
    const-string v3, "setEapOpenSslCiphers"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1553
    :goto_22
    const-string v3, "setEapOpenSslCiphers"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1557
    :goto_27
    monitor-exit v0

    return v2

    .line 1558
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private enableTlsSuiteBEapPhase1Param(Z)Z
    .registers 5

    .line 1521
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1523
    :try_start_3
    const-string v1, "setEapPhase1Params"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1524
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1527
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->enableTlsSuiteBEapPhase1Param(Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1528
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1532
    :goto_1c
    const-string v1, "setEapPhase1Params"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1530
    :goto_22
    const-string v1, "setEapPhase1Params"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1534
    :goto_27
    monitor-exit v0

    return v2

    .line 1535
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private frameworkToAidlTlsVersion(I)I
    .registers 3

    if-eqz p1, :cond_20

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1f

    const/4 p0, 0x2

    if-eq p1, p0, :cond_1f

    const/4 p0, 0x3

    if-eq p1, p0, :cond_1f

    .line 3741
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid TLS version: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantStaNetworkHalAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_1f
    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method

.method private getBssid()Z
    .registers 5

    .line 2275
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2277
    :try_start_3
    const-string v1, "getBssid"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2278
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2281
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getBssid()[B

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mBssid:[B
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2282
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2286
    :goto_1f
    const-string v3, "getBssid"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2284
    :goto_25
    const-string v3, "getBssid"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2288
    :goto_2a
    monitor-exit v0

    return v2

    .line 2289
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapAltSubjectMatch()Z
    .registers 5

    .line 2873
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2875
    :try_start_3
    const-string v1, "getEapAltSubjectMatch"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2876
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2879
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapAltSubjectMatch()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapAltSubjectMatch:Ljava/lang/String;
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2880
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2884
    :goto_1f
    const-string v3, "getEapAltSubjectMatch"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2882
    :goto_25
    const-string v3, "getEapAltSubjectMatch"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2886
    :goto_2a
    monitor-exit v0

    return v2

    .line 2887
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapAnonymousIdentity()Z
    .registers 5

    .line 2696
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2698
    :try_start_3
    const-string v1, "getEapAnonymousIdentity"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2699
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2702
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapAnonymousIdentity()[B

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapAnonymousIdentity:[B
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2703
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2707
    :goto_1f
    const-string v3, "getEapAnonymousIdentity"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2705
    :goto_25
    const-string v3, "getEapAnonymousIdentity"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2709
    :goto_2a
    monitor-exit v0

    return v2

    .line 2710
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapCACert()Z
    .registers 5

    .line 2757
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2759
    :try_start_3
    const-string v1, "getEapCACert"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2760
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2763
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapCACert()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapCACert:Ljava/lang/String;
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2764
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2768
    :goto_1f
    const-string v3, "getEapCACert"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2766
    :goto_25
    const-string v3, "getEapCACert"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2770
    :goto_2a
    monitor-exit v0

    return v2

    .line 2771
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapCAPath()Z
    .registers 5

    .line 2780
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2782
    :try_start_3
    const-string v1, "getEapCAPath"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2783
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2786
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapCAPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapCAPath:Ljava/lang/String;
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2787
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2791
    :goto_1f
    const-string v3, "getEapCAPath"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2789
    :goto_25
    const-string v3, "getEapCAPath"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2793
    :goto_2a
    monitor-exit v0

    return v2

    .line 2794
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapClientCert()Z
    .registers 5

    .line 2804
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2806
    :try_start_3
    const-string v1, "getEapClientCert"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2807
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2810
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapClientCert()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapClientCert:Ljava/lang/String;
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2811
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2815
    :goto_1f
    const-string v3, "getEapClientCert"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2813
    :goto_25
    const-string v3, "getEapClientCert"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2817
    :goto_2a
    monitor-exit v0

    return v2

    .line 2818
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapDomainSuffixMatch()Z
    .registers 5

    .line 2942
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2944
    :try_start_3
    const-string v1, "getEapDomainSuffixMatch"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2945
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2948
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapDomainSuffixMatch()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapDomainSuffixMatch:Ljava/lang/String;
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2949
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2953
    :goto_1f
    const-string v3, "getEapDomainSuffixMatch"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2951
    :goto_25
    const-string v3, "getEapDomainSuffixMatch"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2955
    :goto_2a
    monitor-exit v0

    return v2

    .line 2956
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapEngine()Z
    .registers 5

    .line 2896
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2898
    :try_start_3
    const-string v1, "getEapEngine"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2899
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2902
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapEngine()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapEngine:Z
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2903
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2907
    :goto_1f
    const-string v3, "getEapEngine"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2905
    :goto_25
    const-string v3, "getEapEngine"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2909
    :goto_2a
    monitor-exit v0

    return v2

    .line 2910
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapEngineId()Z
    .registers 5

    .line 2919
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2921
    :try_start_3
    const-string v1, "getEapEngineId"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2922
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2925
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapEngineId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapEngineID:Ljava/lang/String;
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2926
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2930
    :goto_1f
    const-string v3, "getEapEngineId"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2928
    :goto_25
    const-string v3, "getEapEngineId"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2932
    :goto_2a
    monitor-exit v0

    return v2

    .line 2933
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapIdentity()Z
    .registers 5

    .line 2673
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2675
    :try_start_3
    const-string v1, "getEapIdentity"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2676
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2679
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapIdentity()[B

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapIdentity:[B
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2680
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2684
    :goto_1f
    const-string v3, "getEapIdentity"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2682
    :goto_25
    const-string v3, "getEapIdentity"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2686
    :goto_2a
    monitor-exit v0

    return v2

    .line 2687
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapMethod()Z
    .registers 5

    .line 2627
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2629
    :try_start_3
    const-string v1, "getEapMethod"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2630
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2633
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapMethod()I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapMethod:I
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2634
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2638
    :goto_1f
    const-string v3, "getEapMethod"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2636
    :goto_25
    const-string v3, "getEapMethod"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2640
    :goto_2a
    monitor-exit v0

    return v2

    .line 2641
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapPassword()Z
    .registers 5

    .line 2734
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2736
    :try_start_3
    const-string v1, "getEapPassword"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2737
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2740
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapPassword()[B

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapPassword:[B
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2741
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2745
    :goto_1f
    const-string v3, "getEapPassword"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2743
    :goto_25
    const-string v3, "getEapPassword"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2747
    :goto_2a
    monitor-exit v0

    return v2

    .line 2748
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapPhase2Method()Z
    .registers 5

    .line 2650
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2652
    :try_start_3
    const-string v1, "getEapPhase2Method"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2653
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2656
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapPhase2Method()I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapPhase2Method:I
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2657
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2661
    :goto_1f
    const-string v3, "getEapPhase2Method"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2659
    :goto_25
    const-string v3, "getEapPhase2Method"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2663
    :goto_2a
    monitor-exit v0

    return v2

    .line 2664
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapPrivateKeyId()Z
    .registers 5

    .line 2827
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2829
    :try_start_3
    const-string v1, "getEapPrivateKeyId"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2830
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2833
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapPrivateKeyId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapPrivateKeyId:Ljava/lang/String;
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2834
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2838
    :goto_1f
    const-string v3, "getEapPrivateKeyId"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2836
    :goto_25
    const-string v3, "getEapPrivateKeyId"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2840
    :goto_2a
    monitor-exit v0

    return v2

    .line 2841
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getEapSubjectMatch()Z
    .registers 5

    .line 2850
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2852
    :try_start_3
    const-string v1, "getEapSubjectMatch"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2853
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2856
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getEapSubjectMatch()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapSubjectMatch:Ljava/lang/String;
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2857
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2861
    :goto_1f
    const-string v3, "getEapSubjectMatch"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2859
    :goto_25
    const-string v3, "getEapSubjectMatch"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2863
    :goto_2a
    monitor-exit v0

    return v2

    .line 2864
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getId()Z
    .registers 5

    .line 1239
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1241
    :try_start_3
    const-string v1, "getId"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1242
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 1245
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getId()I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mNetworkId:I
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 1246
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 1250
    :goto_1f
    const-string v3, "getId"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 1248
    :goto_25
    const-string v3, "getId"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1252
    :goto_2a
    monitor-exit v0

    return v2

    .line 1253
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getIdStr()Z
    .registers 5

    .line 2966
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2968
    :try_start_3
    const-string v1, "getIdStr"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2969
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2972
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getIdStr()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mIdStr:Ljava/lang/String;
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2973
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2977
    :goto_1f
    const-string v3, "getIdStr"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2975
    :goto_25
    const-string v3, "getIdStr"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2979
    :goto_2a
    monitor-exit v0

    return v2

    .line 2980
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getKeyMgmt()Z
    .registers 5

    .line 2322
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2324
    :try_start_3
    const-string v1, "getKeyMgmt"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2325
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2328
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getKeyMgmt()I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mKeyMgmtMask:I
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2329
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2333
    :goto_1f
    const-string v3, "getKeyMgmt"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2331
    :goto_25
    const-string v3, "getKeyMgmt"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2335
    :goto_2a
    monitor-exit v0

    return v2

    .line 2336
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getOcsp()Z
    .registers 8

    .line 3374
    const-string v0, "Invalid HAL OCSP value "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3376
    :try_start_5
    const-string v2, "getOcsp"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    .line 3377
    monitor-exit v1
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_10

    return v3

    :catchall_10
    move-exception p0

    goto :goto_50

    .line 3381
    :cond_12
    :try_start_12
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getOcsp()I

    move-result v2

    .line 3382
    iput v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mOcsp:I

    const/4 v4, 0x1

    if-eq v2, v4, :cond_3f

    const/4 v5, 0x2

    if-eq v2, v5, :cond_3c

    const/4 v5, 0x3

    if-eq v2, v5, :cond_39

    .line 3394
    const-string v5, "SupplicantStaNetworkHalAidlImpl"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_41

    :catch_35
    move-exception v0

    goto :goto_43

    :catch_37
    move-exception v0

    goto :goto_49

    .line 3391
    :cond_39
    iput v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mOcsp:I

    goto :goto_41

    .line 3388
    :cond_3c
    iput v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mOcsp:I

    goto :goto_41

    .line 3385
    :cond_3f
    iput v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mOcsp:I
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_41} :catch_37
    .catch Landroid/os/ServiceSpecificException; {:try_start_12 .. :try_end_41} :catch_35
    .catchall {:try_start_12 .. :try_end_41} :catchall_10

    .line 3397
    :goto_41
    :try_start_41
    monitor-exit v1

    return v4

    .line 3401
    :goto_43
    const-string v2, "getOcsp"

    invoke-direct {p0, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_4e

    .line 3399
    :goto_49
    const-string v2, "getOcsp"

    invoke-direct {p0, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3403
    :goto_4e
    monitor-exit v1

    return v3

    .line 3404
    :goto_50
    monitor-exit v1
    :try_end_51
    .catchall {:try_start_41 .. :try_end_51} :catchall_10

    throw p0
.end method

.method private getOptimalMinimumTlsVersion(Landroid/net/wifi/WifiEnterpriseConfig;)I
    .registers 4

    .line 889
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWpaDriverFeatures:Ljava/util/BitSet;

    const/16 v0, 0x38

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x3

    goto :goto_d

    :cond_c
    const/4 p0, 0x2

    .line 893
    :goto_d
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getMinimumTlsVersion()I

    move-result p1

    if-le p1, p0, :cond_34

    .line 895
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The required minimum TLS version "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " exceeds the maximum supported TLS version "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", fallback to the maximum supported TLS version."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SupplicantStaNetworkHalAidlImpl"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    :cond_34
    return p1
.end method

.method private getPsk()Z
    .registers 5

    .line 2510
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2512
    :try_start_3
    const-string v1, "getPsk"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2513
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2516
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getPsk()[B

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mPsk:[B
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2517
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2521
    :goto_1f
    const-string v3, "getPsk"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2519
    :goto_25
    const-string v3, "getPsk"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2523
    :goto_2a
    monitor-exit v0

    return v2

    .line 2524
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getPskPassphrase()Z
    .registers 5

    .line 2464
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2466
    :try_start_3
    const-string v1, "getPskPassphrase"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2467
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2470
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getPskPassphrase()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mPskPassphrase:Ljava/lang/String;
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2471
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2475
    :goto_1f
    const-string v3, "getPskPassphrase"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2473
    :goto_25
    const-string v3, "getPskPassphrase"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2477
    :goto_2a
    monitor-exit v0

    return v2

    .line 2478
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getRequirePmf()Z
    .registers 5

    .line 2581
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2583
    :try_start_3
    const-string v1, "getRequirePmf"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2584
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2587
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getRequirePmf()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mRequirePmf:Z
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2588
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2592
    :goto_1f
    const-string v3, "getRequirePmf"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2590
    :goto_25
    const-string v3, "getRequirePmf"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2594
    :goto_2a
    monitor-exit v0

    return v2

    .line 2595
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getScanSsid()Z
    .registers 5

    .line 2299
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2301
    :try_start_3
    const-string v1, "getScanSsid"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2302
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2305
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getScanSsid()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mScanSsid:Z
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2306
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2310
    :goto_1f
    const-string v3, "getScanSsid"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2308
    :goto_25
    const-string v3, "getScanSsid"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2312
    :goto_2a
    monitor-exit v0

    return v2

    .line 2313
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getSsid()Z
    .registers 5

    .line 2252
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2254
    :try_start_3
    const-string v1, "getSsid"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2255
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2258
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getSsid()[B

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mSsid:[B
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2259
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2263
    :goto_1f
    const-string v3, "getSsid"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2261
    :goto_25
    const-string v3, "getSsid"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2265
    :goto_2a
    monitor-exit v0

    return v2

    .line 2266
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getWapiCertSuite()Z
    .registers 5

    .line 2604
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2606
    :try_start_3
    const-string v1, "getWapiCertSuite"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2607
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2610
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getWapiCertSuite()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWapiCertSuite:Ljava/lang/String;
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2611
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2615
    :goto_1f
    const-string v3, "getWapiCertSuite"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2613
    :goto_25
    const-string v3, "getWapiCertSuite"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2617
    :goto_2a
    monitor-exit v0

    return v2

    .line 2618
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getWepKey(I)Z
    .registers 5

    .line 2535
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2537
    :try_start_3
    const-string v1, "keyIdx"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2538
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2541
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getWepKey(I)[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWepKey:[B
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2542
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception p1

    goto :goto_1f

    :catch_1d
    move-exception p1

    goto :goto_25

    .line 2546
    :goto_1f
    const-string v1, "keyIdx"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2544
    :goto_25
    const-string v1, "keyIdx"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2548
    :goto_2a
    monitor-exit v0

    return v2

    .line 2549
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private getWepTxKeyIdx()Z
    .registers 5

    .line 2558
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2560
    :try_start_3
    const-string v1, "getWepTxKeyIdx"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2561
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 2564
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->getWepTxKeyIdx()I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWepTxKeyIdx:I
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1b
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    const/4 p0, 0x1

    .line 2565
    :try_start_19
    monitor-exit v0

    return p0

    :catch_1b
    move-exception v1

    goto :goto_1f

    :catch_1d
    move-exception v1

    goto :goto_25

    .line 2569
    :goto_1f
    const-string v3, "getWepTxKeyIdx"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 2567
    :goto_25
    const-string v3, "getWepTxKeyIdx"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2571
    :goto_2a
    monitor-exit v0

    return v2

    .line 2572
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 6

    .line 3519
    const-string v0, "ISupplicantStaNetwork."

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 3520
    :try_start_6
    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    .line 3521
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3523
    monitor-exit v1

    return-void

    :catchall_20
    move-exception p0

    monitor-exit v1
    :try_end_22
    .catchall {:try_start_6 .. :try_end_22} :catchall_20

    throw p0
.end method

.method private handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V
    .registers 6

    .line 3527
    const-string v0, "ISupplicantStaNetwork."

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 3528
    :try_start_5
    const-string v1, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with service specific exception: "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3530
    monitor-exit p0

    return-void

    :catchall_1d
    move-exception p1

    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_5 .. :try_end_1f} :catchall_1d

    throw p1
.end method

.method private isServiceVersionIsAtLeast(I)Z
    .registers 2

    .line 179
    iget p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mServiceVersion:I

    if-gt p1, p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private loadWifiEnterpriseConfig(Ljava/lang/String;Landroid/net/wifi/WifiEnterpriseConfig;)Z
    .registers 6

    .line 567
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p1

    const/4 v0, 0x0

    if-nez p2, :cond_b

    .line 569
    :try_start_6
    monitor-exit p1

    return v0

    :catchall_8
    move-exception p0

    goto/16 :goto_158

    .line 572
    :cond_b
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapMethod()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_14f

    .line 573
    iget v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapMethod:I

    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->supplicantToWifiConfigurationEapMethod(I)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    .line 580
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapPhase2Method()Z

    move-result v1

    if-eqz v1, :cond_146

    .line 581
    iget v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapPhase2Method:I

    .line 582
    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->supplicantToWifiConfigurationEapPhase2Method(I)I

    move-result v0

    .line 581
    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiEnterpriseConfig;->setPhase2Method(I)V

    .line 589
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapIdentity()Z

    move-result v0

    if-eqz v0, :cond_43

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapIdentity:[B

    invoke-static {v0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    if-nez v0, :cond_43

    .line 590
    const-string v0, "identity"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapIdentity:[B

    .line 592
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->stringFromByteArray([B)Ljava/lang/String;

    move-result-object v1

    .line 590
    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 595
    :cond_43
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapAnonymousIdentity()Z

    move-result v0

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapAnonymousIdentity:[B

    invoke-static {v0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    if-nez v0, :cond_5c

    .line 596
    const-string v0, "anonymous_identity"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapAnonymousIdentity:[B

    .line 598
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->stringFromByteArray([B)Ljava/lang/String;

    move-result-object v1

    .line 596
    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    :cond_5c
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapPassword()Z

    move-result v0

    if-eqz v0, :cond_75

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapPassword:[B

    invoke-static {v0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    if-nez v0, :cond_75

    .line 602
    const-string v0, "password"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapPassword:[B

    .line 604
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->stringFromByteArray([B)Ljava/lang/String;

    move-result-object v1

    .line 602
    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 607
    :cond_75
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapClientCert()Z

    move-result v0

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapClientCert:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8a

    .line 608
    const-string v0, "client_cert"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapClientCert:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 611
    :cond_8a
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapCACert()Z

    move-result v0

    if-eqz v0, :cond_9f

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapCACert:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9f

    .line 612
    const-string v0, "ca_cert"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapCACert:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 615
    :cond_9f
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getOcsp()Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 616
    iget v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mOcsp:I

    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiEnterpriseConfig;->setOcsp(I)V

    .line 619
    :cond_aa
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapSubjectMatch()Z

    move-result v0

    if-eqz v0, :cond_bf

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapSubjectMatch:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bf

    .line 620
    const-string v0, "subject_match"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapSubjectMatch:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 623
    :cond_bf
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapEngineId()Z

    move-result v0

    if-eqz v0, :cond_d4

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapEngineID:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d4

    .line 624
    const-string v0, "engine_id"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapEngineID:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 627
    :cond_d4
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapEngine()Z

    move-result v0

    if-eqz v0, :cond_f0

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapEngineID:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f0

    .line 628
    const-string v0, "engine"

    .line 630
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapEngine:Z

    if-eqz v1, :cond_eb

    .line 631
    const-string v1, "1"

    goto :goto_ed

    .line 632
    :cond_eb
    const-string v1, "0"

    .line 628
    :goto_ed
    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 635
    :cond_f0
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapPrivateKeyId()Z

    move-result v0

    if-eqz v0, :cond_105

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapPrivateKeyId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_105

    .line 636
    const-string v0, "key_id"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapPrivateKeyId:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 639
    :cond_105
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapAltSubjectMatch()Z

    move-result v0

    if-eqz v0, :cond_11a

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapAltSubjectMatch:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11a

    .line 640
    const-string v0, "altsubject_match"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapAltSubjectMatch:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 644
    :cond_11a
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapDomainSuffixMatch()Z

    move-result v0

    if-eqz v0, :cond_12f

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapDomainSuffixMatch:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12f

    .line 645
    const-string v0, "domain_suffix_match"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapDomainSuffixMatch:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 649
    :cond_12f
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapCAPath()Z

    move-result v0

    if-eqz v0, :cond_144

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapCAPath:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_144

    .line 650
    const-string v0, "ca_path"

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapCAPath:Ljava/lang/String;

    invoke-virtual {p2, v0, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 652
    :cond_144
    monitor-exit p1

    return v2

    .line 585
    :cond_146
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p2, "Failed to get eap phase2 method"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    monitor-exit p1

    return v0

    .line 576
    :cond_14f
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p2, "Failed to get eap method. Assuming not an enterprise network"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    monitor-exit p1

    return v2

    .line 653
    :goto_158
    monitor-exit p1
    :try_end_159
    .catchall {:try_start_6 .. :try_end_159} :catchall_8

    throw p0
.end method

.method public static parseNetworkExtra(Ljava/lang/String;)Ljava/util/Map;
    .registers 7

    .line 3649
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 3657
    :cond_8
    :try_start_8
    new-instance v0, Lorg/json/JSONObject;

    const-string v2, "UTF-8"

    invoke-static {p0, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 3658
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 3659
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 3660
    :cond_1c
    :goto_1c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_38

    .line 3661
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 3662
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 3663
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_1c

    .line 3664
    check-cast v4, Ljava/lang/String;

    invoke-interface {p0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_8 .. :try_end_35} :catch_36
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_35} :catch_39

    goto :goto_1c

    :catch_36
    move-exception p0

    goto :goto_3a

    :cond_38
    return-object p0

    :catch_39
    return-object v1

    .line 3669
    :goto_3a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unable to deserialize networkExtra: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaNetworkHalAidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private static rcoiToByteArray(J)[B
    .registers 6

    const-wide v0, 0xffffffffffL

    and-long/2addr v0, p0

    const-wide v2, 0xffff000000L

    and-long/2addr p0, v2

    const-wide/16 v2, 0x0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_14

    const/4 p0, 0x5

    goto :goto_15

    :cond_14
    const/4 p0, 0x3

    .line 3692
    :goto_15
    new-array p1, p0, [B

    add-int/lit8 p0, p0, -0x1

    :goto_19
    if-ltz p0, :cond_28

    const-wide/16 v2, 0xff

    and-long/2addr v2, v0

    long-to-int v2, v2

    int-to-byte v2, v2

    .line 3694
    aput-byte v2, p1, p0

    const/16 v2, 0x8

    shr-long/2addr v0, v2

    add-int/lit8 p0, p0, -0x1

    goto :goto_19

    :cond_28
    return-object p1
.end method

.method private registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;)Z
    .registers 5

    .line 1267
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1269
    :try_start_3
    const-string v1, "registerCallback"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1270
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1273
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1274
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1278
    :goto_1c
    const-string v1, "registerCallback"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1276
    :goto_22
    const-string v1, "registerCallback"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1280
    :goto_27
    monitor-exit v0

    return v2

    .line 1281
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private registerNewCallback(ILjava/lang/String;)Z
    .registers 12

    .line 1285
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1286
    :try_start_3
    new-instance v2, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    move-object v3, p0

    move v4, p1

    move-object v5, p2

    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/SupplicantStaNetworkCallbackAidlImpl;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiMonitor;)V

    .line 1290
    invoke-direct {v3, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;)Z

    move-result p0

    if-nez p0, :cond_24

    .line 1291
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "Failed to register callback."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 1292
    monitor-exit v1

    return p0

    :catchall_21
    move-exception v0

    move-object p0, v0

    goto :goto_29

    .line 1294
    :cond_24
    iput-object v2, v3, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetworkCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;

    const/4 p0, 0x1

    .line 1295
    monitor-exit v1

    return p0

    .line 1296
    :goto_29
    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_21

    throw p0
.end method

.method private removeFastTransitionFlags(Ljava/util/BitSet;)Ljava/util/BitSet;
    .registers 3

    .line 3557
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 3558
    :try_start_3
    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/BitSet;

    const/4 v0, 0x6

    .line 3559
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->clear(I)V

    const/4 v0, 0x7

    .line 3560
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->clear(I)V

    .line 3561
    monitor-exit p0

    return-object p1

    :catchall_13
    move-exception p1

    .line 3562
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p1
.end method

.method private removePskSaeUpgradableTypeFlags(Ljava/util/BitSet;)Ljava/util/BitSet;
    .registers 3

    const/4 p0, 0x1

    .line 3619
    invoke-virtual {p1, p0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    if-eqz p0, :cond_19

    const/16 p0, 0x8

    .line 3620
    invoke-virtual {p1, p0}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_19

    .line 3623
    :cond_10
    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/BitSet;

    .line 3624
    invoke-virtual {p1, p0}, Ljava/util/BitSet;->clear(I)V

    :cond_19
    :goto_19
    return-object p1
.end method

.method private removeSha256KeyMgmtFlags(Ljava/util/BitSet;)Ljava/util/BitSet;
    .registers 3

    .line 3585
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 3586
    :try_start_3
    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/BitSet;

    const/16 v0, 0xb

    .line 3587
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->clear(I)V

    const/16 v0, 0xc

    .line 3588
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->clear(I)V

    .line 3589
    monitor-exit p0

    return-object p1

    :catchall_15
    move-exception p1

    .line 3590
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method private saveDppConnectionConfig(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 6

    .line 663
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 665
    :try_start_3
    const-string v1, "setDppKeys"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 666
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_40

    .line 669
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;-><init>()V

    .line 670
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppConnector()[B

    move-result-object v3

    iput-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;->connector:[B

    .line 671
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppCSignKey()[B

    move-result-object v3

    iput-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;->cSign:[B

    .line 672
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppNetAccessKey()[B

    move-result-object p1

    iput-object p1, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;->netAccessKey:[B

    .line 673
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {p1, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setDppKeys(Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;)V
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_2c} :catch_31
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_2c} :catch_2f
    .catchall {:try_start_10 .. :try_end_2c} :catchall_e

    const/4 p0, 0x1

    .line 674
    :try_start_2d
    monitor-exit v0

    return p0

    :catch_2f
    move-exception p1

    goto :goto_33

    :catch_31
    move-exception p1

    goto :goto_39

    .line 678
    :goto_33
    const-string v1, "setDppKeys"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_3e

    .line 676
    :goto_39
    const-string v1, "setDppKeys"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 680
    :goto_3e
    monitor-exit v0

    return v2

    .line 681
    :goto_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_2d .. :try_end_41} :catchall_e

    throw p0
.end method

.method private saveSuiteBConfig(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 6

    .line 691
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 692
    :try_start_3
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    .line 693
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_1a

    .line 695
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "No available security params."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 696
    monitor-exit v0

    return v1

    :catchall_17
    move-exception p0

    goto/16 :goto_a2

    .line 700
    :cond_1a
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getAllowedGroupCiphers()Ljava/util/BitSet;

    move-result-object v2

    .line 701
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v3

    if-eqz v3, :cond_37

    .line 702
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->wifiConfigurationToSupplicantGroupCipherMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setGroupCipher(I)Z

    move-result v2

    if-nez v2, :cond_37

    .line 704
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "Failed to set Group Cipher"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 705
    monitor-exit v0

    return v1

    .line 708
    :cond_37
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getAllowedPairwiseCiphers()Ljava/util/BitSet;

    move-result-object v2

    .line 709
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v3

    if-eqz v3, :cond_54

    .line 710
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->wifiConfigurationToSupplicantPairwiseCipherMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setPairwiseCipher(I)Z

    move-result v2

    if-nez v2, :cond_54

    .line 712
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "Failed to set PairwiseCipher"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 713
    monitor-exit v0

    return v1

    .line 717
    :cond_54
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getAllowedGroupManagementCiphers()Ljava/util/BitSet;

    move-result-object v2

    .line 718
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v3

    if-eqz v3, :cond_71

    .line 719
    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->wifiConfigurationToSupplicantGroupMgmtCipherMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setGroupMgmtCipher(I)Z

    move-result v2

    if-nez v2, :cond_71

    .line 721
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "Failed to set GroupMgmtCipher"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 722
    monitor-exit v0

    return v1

    .line 725
    :cond_71
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getAllowedSuiteBCiphers()Ljava/util/BitSet;

    move-result-object p1

    const/4 v2, 0x1

    .line 726
    invoke-virtual {p1, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-eqz v3, :cond_8b

    .line 727
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->enableTlsSuiteBEapPhase1Param(Z)Z

    move-result p0

    if-nez p0, :cond_a0

    .line 728
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "Failed to set TLSSuiteB"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    monitor-exit v0

    return v1

    .line 731
    :cond_8b
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    if-eqz p1, :cond_a0

    .line 732
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->enableSuiteBEapOpenSslCiphers()Z

    move-result p0

    if-nez p0, :cond_a0

    .line 733
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "Failed to set OpensslCipher"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 734
    monitor-exit v0

    return v1

    .line 738
    :cond_a0
    monitor-exit v0

    return v2

    .line 739
    :goto_a2
    monitor-exit v0
    :try_end_a3
    .catchall {:try_start_3 .. :try_end_a3} :catchall_17

    throw p0
.end method

.method private saveWifiEnterpriseConfig(Ljava/lang/String;Landroid/net/wifi/WifiEnterpriseConfig;)Z
    .registers 8

    .line 750
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p2, :cond_b

    .line 752
    :try_start_6
    monitor-exit v0

    return v1

    :catchall_8
    move-exception p0

    goto/16 :goto_35f

    .line 755
    :cond_b
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v2

    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->wifiConfigurationToSupplicantEapMethod(I)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapMethod(I)Z

    move-result v2

    if-nez v2, :cond_38

    .line 756
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap method: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 757
    monitor-exit v0

    return v1

    .line 761
    :cond_38
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result v2

    .line 760
    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->wifiConfigurationToSupplicantEapPhase2Method(I)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapPhase2Method(I)Z

    move-result v2

    if-nez v2, :cond_65

    .line 762
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap phase 2 method: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 763
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 762
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 764
    monitor-exit v0

    return v1

    .line 766
    :cond_65
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v2

    if-eqz v2, :cond_84

    .line 767
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v2

    if-eqz v2, :cond_84

    .line 768
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getStrictConservativePeerMode()Z

    move-result v2

    if-eqz v2, :cond_84

    .line 769
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->enableStrictConservativePeerMode()Z

    move-result v2

    if-nez v2, :cond_84

    .line 770
    const-string v2, "SupplicantStaNetworkHalAidlImpl"

    const-string v3, "failed or not support to set strict conservative peer mode."

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 776
    :cond_84
    const-string v2, "identity"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 777
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_b5

    .line 778
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArray(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapIdentity([B)Z

    move-result v3

    if-nez v3, :cond_b5

    .line 779
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap identity: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 780
    monitor-exit v0

    return v1

    .line 783
    :cond_b5
    const-string v2, "anonymous_identity"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 784
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_101

    .line 785
    const-string v3, "decorated_username_prefix"

    .line 786
    invoke-virtual {p2, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 787
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_dc

    .line 788
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 790
    :cond_dc
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArray(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapAnonymousIdentity([B)Z

    move-result v3

    if-nez v3, :cond_101

    .line 791
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap anonymous identity: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 792
    monitor-exit v0

    return v1

    .line 796
    :cond_101
    const-string v2, "password"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 797
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_12f

    .line 798
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapPassword([B)Z

    move-result v2

    if-nez v2, :cond_12f

    .line 799
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap password"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    monitor-exit v0

    return v1

    .line 803
    :cond_12f
    const-string v2, "client_cert"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 804
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_15c

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapClientCert(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_15c

    .line 805
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap client cert: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 806
    monitor-exit v0

    return v1

    .line 809
    :cond_15c
    const-string v2, "ca_cert"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 810
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_189

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapCACert(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_189

    .line 811
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap ca cert: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 812
    monitor-exit v0

    return v1

    .line 815
    :cond_189
    const-string v2, "subject_match"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 816
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1b6

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapSubjectMatch(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1b6

    .line 817
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap subject match: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 818
    monitor-exit v0

    return v1

    .line 821
    :cond_1b6
    const-string v2, "engine_id"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 822
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1e3

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapEngineID(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1e3

    .line 823
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap engine id: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 824
    monitor-exit v0

    return v1

    .line 827
    :cond_1e3
    const-string v2, "engine"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 828
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_216

    .line 829
    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 828
    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapEngine(Z)Z

    move-result v3

    if-nez v3, :cond_216

    .line 830
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap engine: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 831
    monitor-exit v0

    return v1

    .line 834
    :cond_216
    const-string v2, "key_id"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 835
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_243

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapPrivateKeyId(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_243

    .line 836
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap private key: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 837
    monitor-exit v0

    return v1

    .line 840
    :cond_243
    const-string v2, "altsubject_match"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 841
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_270

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapAltSubjectMatch(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_270

    .line 842
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap alt subject match: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 843
    monitor-exit v0

    return v1

    .line 846
    :cond_270
    const-string v2, "domain_suffix_match"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 847
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_29d

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapDomainSuffixMatch(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_29d

    .line 848
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap domain suffix match: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 849
    monitor-exit v0

    return v1

    .line 852
    :cond_29d
    const-string v2, "ca_path"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 853
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2ca

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapCAPath(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2ca

    .line 854
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap ca path: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 855
    monitor-exit v0

    return v1

    .line 858
    :cond_2ca
    const-string v2, "proactive_key_caching"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 859
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2fd

    .line 860
    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapProactiveKeyCaching(Z)Z

    move-result v3

    if-nez v3, :cond_2fd

    .line 861
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set proactive key caching: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 862
    monitor-exit v0

    return v1

    .line 865
    :cond_2fd
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getOcsp()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setOcsp(I)Z

    move-result v2

    if-nez v2, :cond_310

    .line 866
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set ocsp"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 867
    monitor-exit v0

    return v1

    .line 870
    :cond_310
    const-string v2, "eap_erp"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 871
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_343

    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_343

    .line 872
    invoke-direct {p0, v4}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapErp(Z)Z

    move-result v2

    if-nez v2, :cond_343

    .line 873
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap erp"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 874
    monitor-exit v0

    return v1

    :cond_343
    const/4 p1, 0x2

    .line 877
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->isServiceVersionIsAtLeast(I)Z

    move-result p1

    if-eqz p1, :cond_35d

    .line 878
    invoke-direct {p0, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getOptimalMinimumTlsVersion(Landroid/net/wifi/WifiEnterpriseConfig;)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setMinimumTlsVersionEapPhase1Param(I)Z

    move-result p0

    if-nez p0, :cond_35d

    .line 879
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "Failed to set the minimum TLS version"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 880
    monitor-exit v0

    return v1

    .line 883
    :cond_35d
    monitor-exit v0

    return v4

    .line 884
    :goto_35f
    monitor-exit v0
    :try_end_360
    .catchall {:try_start_6 .. :try_end_360} :catchall_8

    throw p0
.end method

.method private sendNetworkEapIdentityResponse([B[B)Z
    .registers 6

    .line 3312
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3314
    :try_start_3
    const-string v1, "sendNetworkEapIdentityResponse"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3315
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 3318
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->sendNetworkEapIdentityResponse([B[B)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 3320
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 3324
    :goto_1c
    const-string p2, "sendNetworkEapIdentityResponse"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 3322
    :goto_22
    const-string p2, "sendNetworkEapIdentityResponse"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3326
    :goto_27
    monitor-exit v0

    return v2

    .line 3327
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private sendNetworkEapSimGsmAuthResponse([Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;)Z
    .registers 5

    .line 3114
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3116
    :try_start_3
    const-string v1, "sendNetworkEapSimGsmAuthResponse"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3117
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 3120
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->sendNetworkEapSimGsmAuthResponse([Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 3121
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 3125
    :goto_1c
    const-string v1, "sendNetworkEapSimGsmAuthResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 3123
    :goto_22
    const-string v1, "sendNetworkEapSimGsmAuthResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3127
    :goto_27
    monitor-exit v0

    return v2

    .line 3128
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private sendNetworkEapSimUmtsAuthResponse(Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;)Z
    .registers 5

    .line 3201
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3203
    :try_start_3
    const-string v1, "sendNetworkEapSimUmtsAuthResponse"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3204
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 3207
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->sendNetworkEapSimUmtsAuthResponse(Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 3208
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 3212
    :goto_1c
    const-string v1, "sendNetworkEapSimUmtsAuthResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 3210
    :goto_22
    const-string v1, "sendNetworkEapSimUmtsAuthResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3214
    :goto_27
    monitor-exit v0

    return v2

    .line 3215
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private sendNetworkEapSimUmtsAutsResponse([B)Z
    .registers 5

    .line 3246
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3248
    :try_start_3
    const-string v1, "sendNetworkEapSimUmtsAutsResponse"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3249
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 3252
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->sendNetworkEapSimUmtsAutsResponse([B)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 3253
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 3257
    :goto_1c
    const-string v1, "sendNetworkEapSimUmtsAutsResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 3255
    :goto_22
    const-string v1, "sendNetworkEapSimUmtsAutsResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3259
    :goto_27
    monitor-exit v0

    return v2

    .line 3260
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setAuthAlg(I)Z
    .registers 5

    .line 1469
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1471
    :try_start_3
    const-string v1, "setAuthAlg"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1472
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1475
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setAuthAlg(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1476
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1480
    :goto_1c
    const-string v1, "setAuthAlg"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1478
    :goto_22
    const-string v1, "setAuthAlg"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1482
    :goto_27
    monitor-exit v0

    return v2

    .line 1483
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setBssid([B)Z
    .registers 5

    .line 1370
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1372
    :try_start_3
    const-string v1, "setBssid"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1373
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1376
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setBssid([B)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1377
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1381
    :goto_1c
    const-string v1, "setBssid"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1379
    :goto_22
    const-string v1, "setBssid"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1383
    :goto_27
    monitor-exit v0

    return v2

    .line 1384
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapAltSubjectMatch(Ljava/lang/String;)Z
    .registers 5

    .line 2051
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2053
    :try_start_3
    const-string v1, "setEapAltSubjectMatch"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2054
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 2057
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapAltSubjectMatch(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2058
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 2062
    :goto_1c
    const-string v1, "setEapAltSubjectMatch"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2060
    :goto_22
    const-string v1, "setEapAltSubjectMatch"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2064
    :goto_27
    monitor-exit v0

    return v2

    .line 2065
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapCACert(Ljava/lang/String;)Z
    .registers 5

    .line 1929
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1931
    :try_start_3
    const-string v1, "setEapCACert"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1932
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1935
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapCACert(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1936
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1940
    :goto_1c
    const-string v1, "setEapCACert"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1938
    :goto_22
    const-string v1, "setEapCACert"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1942
    :goto_27
    monitor-exit v0

    return v2

    .line 1943
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapCAPath(Ljava/lang/String;)Z
    .registers 5

    .line 1953
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1955
    :try_start_3
    const-string v1, "setEapCAPath"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1956
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1959
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapCAPath(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1960
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1964
    :goto_1c
    const-string v1, "setEapCAPath"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1962
    :goto_22
    const-string v1, "setEapCAPath"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1966
    :goto_27
    monitor-exit v0

    return v2

    .line 1967
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapClientCert(Ljava/lang/String;)Z
    .registers 5

    .line 1977
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1979
    :try_start_3
    const-string v1, "setEapClientCert"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1980
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1983
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapClientCert(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1984
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1988
    :goto_1c
    const-string v1, "setEapClientCert"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1986
    :goto_22
    const-string v1, "setEapClientCert"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1990
    :goto_27
    monitor-exit v0

    return v2

    .line 1991
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapDomainSuffixMatch(Ljava/lang/String;)Z
    .registers 5

    .line 2123
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2125
    :try_start_3
    const-string v1, "setEapDomainSuffixMatch"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2126
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 2129
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapDomainSuffixMatch(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2130
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 2134
    :goto_1c
    const-string v1, "setEapDomainSuffixMatch"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2132
    :goto_22
    const-string v1, "setEapDomainSuffixMatch"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2136
    :goto_27
    monitor-exit v0

    return v2

    .line 2137
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapEngine(Z)Z
    .registers 5

    .line 2075
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2077
    :try_start_3
    const-string v1, "setEapEngine"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2078
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 2081
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapEngine(Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2082
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 2086
    :goto_1c
    const-string v1, "setEapEngine"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2084
    :goto_22
    const-string v1, "setEapEngine"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2088
    :goto_27
    monitor-exit v0

    return v2

    .line 2089
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapEngineID(Ljava/lang/String;)Z
    .registers 5

    .line 2099
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2101
    :try_start_3
    const-string v1, "setEapEngineID"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2102
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 2105
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapEngineID(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2106
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 2110
    :goto_1c
    const-string v1, "setEapEngineID"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2108
    :goto_22
    const-string v1, "setEapEngineID"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2112
    :goto_27
    monitor-exit v0

    return v2

    .line 2113
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapErp(Z)Z
    .registers 5

    .line 2229
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2231
    :try_start_3
    const-string v1, "setEapErp"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2232
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 2235
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapErp(Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2236
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 2240
    :goto_1c
    const-string v1, "setEapErp"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2238
    :goto_22
    const-string v1, "setEapErp"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2242
    :goto_27
    monitor-exit v0

    return v2

    .line 2243
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapIdentity([B)Z
    .registers 5

    .line 1857
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1859
    :try_start_3
    const-string v1, "setEapIdentity"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1860
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1863
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapIdentity([B)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1864
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1868
    :goto_1c
    const-string v1, "setEapIdentity"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1866
    :goto_22
    const-string v1, "setEapIdentity"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1870
    :goto_27
    monitor-exit v0

    return v2

    .line 1871
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapMethod(I)Z
    .registers 5

    .line 1806
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1808
    :try_start_3
    const-string v1, "setEapMethod"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1809
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1812
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapMethod(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1813
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1817
    :goto_1c
    const-string v1, "setEapMethod"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1815
    :goto_22
    const-string v1, "setEapMethod"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1819
    :goto_27
    monitor-exit v0

    return v2

    .line 1820
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapPassword([B)Z
    .registers 5

    .line 1905
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1907
    :try_start_3
    const-string v1, "setEapPassword"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1908
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1911
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapPassword([B)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1912
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1916
    :goto_1c
    const-string v1, "setEapPassword"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1914
    :goto_22
    const-string v1, "setEapPassword"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1918
    :goto_27
    monitor-exit v0

    return v2

    .line 1919
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapPhase2Method(I)Z
    .registers 5

    .line 1833
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1835
    :try_start_3
    const-string v1, "setEapPhase2Method"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1836
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1839
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapPhase2Method(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1840
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1844
    :goto_1c
    const-string v1, "setEapPhase2Method"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1842
    :goto_22
    const-string v1, "setEapPhase2Method"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1846
    :goto_27
    monitor-exit v0

    return v2

    .line 1847
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapPrivateKeyId(Ljava/lang/String;)Z
    .registers 5

    .line 2003
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2005
    :try_start_3
    const-string v1, "setEapPrivateKeyId"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2006
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 2009
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapPrivateKeyId(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2010
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 2014
    :goto_1c
    const-string v1, "setEapPrivateKeyId"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2012
    :goto_22
    const-string v1, "setEapPrivateKeyId"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2016
    :goto_27
    monitor-exit v0

    return v2

    .line 2017
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapProactiveKeyCaching(Z)Z
    .registers 5

    .line 2156
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2158
    :try_start_3
    const-string v1, "setEapProactiveKeyCaching"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2159
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 2162
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setProactiveKeyCaching(Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2163
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 2167
    :goto_1c
    const-string v1, "setEapProactiveKeyCaching"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2165
    :goto_22
    const-string v1, "setEapProactiveKeyCaching"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2169
    :goto_27
    monitor-exit v0

    return v2

    .line 2170
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setEapSubjectMatch(Ljava/lang/String;)Z
    .registers 5

    .line 2027
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2029
    :try_start_3
    const-string v1, "setEapSubjectMatch"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2030
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 2033
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapSubjectMatch(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2034
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 2038
    :goto_1c
    const-string v1, "setEapSubjectMatch"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2036
    :goto_22
    const-string v1, "setEapSubjectMatch"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2040
    :goto_27
    monitor-exit v0

    return v2

    .line 2041
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setGroupCipher(I)Z
    .registers 7

    .line 1494
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1496
    :try_start_3
    const-string v1, "setGroupCipher"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1497
    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_40

    .line 1499
    :cond_10
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_27

    .line 1500
    const-string v1, "SupplicantStaNetworkHalAidlImpl"

    const-string v3, "setGroupCipher: 0x%x"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_e

    .line 1503
    :cond_27
    :try_start_27
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setGroupCipher(I)V
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_2c} :catch_31
    .catch Landroid/os/ServiceSpecificException; {:try_start_27 .. :try_end_2c} :catch_2f
    .catchall {:try_start_27 .. :try_end_2c} :catchall_e

    const/4 p0, 0x1

    .line 1504
    :try_start_2d
    monitor-exit v0

    return p0

    :catch_2f
    move-exception p1

    goto :goto_33

    :catch_31
    move-exception p1

    goto :goto_39

    .line 1508
    :goto_33
    const-string v1, "setGroupCipher"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_3e

    .line 1506
    :goto_39
    const-string v1, "setGroupCipher"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1510
    :goto_3e
    monitor-exit v0

    return v2

    .line 1511
    :goto_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_2d .. :try_end_41} :catchall_e

    throw p0
.end method

.method private setGroupMgmtCipher(I)Z
    .registers 5

    .line 1597
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1599
    :try_start_3
    const-string v1, "setGroupMgmtCipher"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1600
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1603
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setGroupMgmtCipher(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1604
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1608
    :goto_1c
    const-string v1, "setGroupMgmtCipher"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1606
    :goto_22
    const-string v1, "setGroupMgmtCipher"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1610
    :goto_27
    monitor-exit v0

    return v2

    .line 1611
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setIdStr(Ljava/lang/String;)Z
    .registers 5

    .line 2181
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2183
    :try_start_3
    const-string v1, "setIdStr"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2184
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 2187
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setIdStr(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2188
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 2192
    :goto_1c
    const-string v1, "setIdStr"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2190
    :goto_22
    const-string v1, "setIdStr"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2194
    :goto_27
    monitor-exit v0

    return v2

    .line 2195
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setKeyMgmt(I)Z
    .registers 5

    .line 1419
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1421
    :try_start_3
    const-string v1, "setKeyMgmt"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1422
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1425
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setKeyMgmt(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1426
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1430
    :goto_1c
    const-string v1, "setKeyMgmt"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1428
    :goto_22
    const-string v1, "setKeyMgmt"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1432
    :goto_27
    monitor-exit v0

    return v2

    .line 1433
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setMinimumTlsVersionEapPhase1Param(I)Z
    .registers 5

    .line 3754
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3756
    :try_start_3
    const-string v1, "setMinimumTlsVersionEapPhase1Param"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3757
    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_31

    .line 3759
    :cond_10
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->frameworkToAidlTlsVersion(I)I

    move-result p1

    if-gez p1, :cond_18

    .line 3761
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    return v2

    .line 3764
    :cond_18
    :try_start_18
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setMinimumTlsVersionEapPhase1Param(I)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_1d} :catch_22
    .catch Landroid/os/ServiceSpecificException; {:try_start_18 .. :try_end_1d} :catch_20
    .catchall {:try_start_18 .. :try_end_1d} :catchall_e

    const/4 p0, 0x1

    .line 3765
    :try_start_1e
    monitor-exit v0

    return p0

    :catch_20
    move-exception p1

    goto :goto_24

    :catch_22
    move-exception p1

    goto :goto_2a

    .line 3769
    :goto_24
    const-string v1, "setMinimumTlsVersionEapPhase1Param"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2f

    .line 3767
    :goto_2a
    const-string v1, "setMinimumTlsVersionEapPhase1Param"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3771
    :goto_2f
    monitor-exit v0

    return v2

    .line 3772
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_1e .. :try_end_32} :catchall_e

    throw p0
.end method

.method private setOcsp(I)Z
    .registers 6

    .line 3337
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3339
    :try_start_3
    const-string v1, "setOcsp"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3340
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_34

    :cond_10
    const/4 v1, 0x1

    if-eq p1, v1, :cond_1b

    const/4 v3, 0x2

    if-eq p1, v3, :cond_1c

    const/4 v3, 0x3

    if-eq p1, v3, :cond_1c

    move v3, v2

    goto :goto_1c

    :cond_1b
    move v3, v1

    .line 3357
    :cond_1c
    :goto_1c
    :try_start_1c
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {p1, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setOcsp(I)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_21} :catch_25
    .catch Landroid/os/ServiceSpecificException; {:try_start_1c .. :try_end_21} :catch_23
    .catchall {:try_start_1c .. :try_end_21} :catchall_e

    .line 3358
    :try_start_21
    monitor-exit v0

    return v1

    :catch_23
    move-exception p1

    goto :goto_27

    :catch_25
    move-exception p1

    goto :goto_2d

    .line 3362
    :goto_27
    const-string v1, "setOcsp"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_32

    .line 3360
    :goto_2d
    const-string v1, "setOcsp"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3364
    :goto_32
    monitor-exit v0

    return v2

    .line 3365
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_21 .. :try_end_35} :catchall_e

    throw p0
.end method

.method private setPairwiseCipher(I)Z
    .registers 7

    .line 1569
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1571
    :try_start_3
    const-string v1, "setPairwiseCipher"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1572
    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_40

    .line 1574
    :cond_10
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_27

    .line 1575
    const-string v1, "SupplicantStaNetworkHalAidlImpl"

    const-string v3, "setPairwiseCipher: 0x%x"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_e

    .line 1578
    :cond_27
    :try_start_27
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setPairwiseCipher(I)V
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_2c} :catch_31
    .catch Landroid/os/ServiceSpecificException; {:try_start_27 .. :try_end_2c} :catch_2f
    .catchall {:try_start_27 .. :try_end_2c} :catchall_e

    const/4 p0, 0x1

    .line 1579
    :try_start_2d
    monitor-exit v0

    return p0

    :catch_2f
    move-exception p1

    goto :goto_33

    :catch_31
    move-exception p1

    goto :goto_39

    .line 1583
    :goto_33
    const-string v1, "setPairwiseCipher"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_3e

    .line 1581
    :goto_39
    const-string v1, "setPairwiseCipher"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1585
    :goto_3e
    monitor-exit v0

    return v2

    .line 1586
    :goto_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_2d .. :try_end_41} :catchall_e

    throw p0
.end method

.method private setProto(I)Z
    .registers 5

    .line 1444
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1446
    :try_start_3
    const-string v1, "setProto"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1447
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1450
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setProto(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1451
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1455
    :goto_1c
    const-string v1, "setProto"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1453
    :goto_22
    const-string v1, "setProto"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1457
    :goto_27
    monitor-exit v0

    return v2

    .line 1458
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setPsk([B)Z
    .registers 6

    .line 1649
    const-string v0, "ISupplicantStaNetwork.setPsk failed: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1651
    :try_start_5
    const-string v2, "setPsk"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    .line 1652
    monitor-exit v1
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_10

    return v3

    :catchall_10
    move-exception p0

    goto :goto_3f

    .line 1655
    :cond_12
    :try_start_12
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setPsk([B)V
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_17} :catch_1e
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_12 .. :try_end_17} :catch_1c
    .catch Landroid/os/ServiceSpecificException; {:try_start_12 .. :try_end_17} :catch_1a
    .catchall {:try_start_12 .. :try_end_17} :catchall_10

    const/4 p0, 0x1

    .line 1656
    :try_start_18
    monitor-exit v1

    return p0

    :catch_1a
    move-exception p1

    goto :goto_20

    :catch_1c
    move-exception p0

    goto :goto_26

    :catch_1e
    move-exception p1

    goto :goto_38

    .line 1662
    :goto_20
    const-string v0, "setPsk"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_3d

    .line 1660
    :goto_26
    const-string p1, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3d

    .line 1658
    :goto_38
    const-string v0, "setPsk"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1664
    :goto_3d
    monitor-exit v1

    return v3

    .line 1665
    :goto_3f
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_18 .. :try_end_40} :catchall_10

    throw p0
.end method

.method private setPskPassphrase(Ljava/lang/String;)Z
    .registers 5

    .line 1624
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1626
    :try_start_3
    const-string v1, "setPskPassphrase"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1627
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1630
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setPskPassphrase(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1631
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1635
    :goto_1c
    const-string v1, "setPskPassphrase"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1633
    :goto_22
    const-string v1, "setPskPassphrase"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1637
    :goto_27
    monitor-exit v0

    return v2

    .line 1638
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setRequirePmf(Z)Z
    .registers 7

    .line 1729
    const-string v0, "setRequirePmf: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1731
    :try_start_5
    const-string v2, "setRequirePmf"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    .line 1732
    monitor-exit v1

    return v3

    :catchall_10
    move-exception p0

    goto :goto_40

    .line 1734
    :cond_12
    iget-boolean v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_27

    .line 1735
    const-string v2, "SupplicantStaNetworkHalAidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_10

    .line 1738
    :cond_27
    :try_start_27
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setRequirePmf(Z)V
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_2c} :catch_31
    .catch Landroid/os/ServiceSpecificException; {:try_start_27 .. :try_end_2c} :catch_2f
    .catchall {:try_start_27 .. :try_end_2c} :catchall_10

    const/4 p0, 0x1

    .line 1739
    :try_start_2d
    monitor-exit v1

    return p0

    :catch_2f
    move-exception p1

    goto :goto_33

    :catch_31
    move-exception p1

    goto :goto_39

    .line 1743
    :goto_33
    const-string v0, "setRequirePmf"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_3e

    .line 1741
    :goto_39
    const-string v0, "setRequirePmf"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1745
    :goto_3e
    monitor-exit v1

    return v3

    .line 1746
    :goto_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_2d .. :try_end_41} :catchall_10

    throw p0
.end method

.method private setSaeH2eMode(B)Z
    .registers 5

    .line 3439
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3441
    :try_start_3
    const-string v1, "setSaeH2eMode"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3442
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 3445
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setSaeH2eMode(B)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 3446
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 3450
    :goto_1c
    const-string v1, "setSaeH2eMode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 3448
    :goto_22
    const-string v1, "setSaeH2eMode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3452
    :goto_27
    monitor-exit v0

    return v2

    .line 3453
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setSaePassword(Ljava/lang/String;)Z
    .registers 5

    .line 2205
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2207
    :try_start_3
    const-string v1, "setSaePassword"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2208
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 2211
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setSaePassword(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2212
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 2216
    :goto_1c
    const-string v1, "setSaePassword"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2214
    :goto_22
    const-string v1, "setSaePassword"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2218
    :goto_27
    monitor-exit v0

    return v2

    .line 2219
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setScanSsid(Z)Z
    .registers 5

    .line 1394
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1396
    :try_start_3
    const-string v1, "setScanSsid"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1397
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1400
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setScanSsid(Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1401
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1405
    :goto_1c
    const-string v1, "setScanSsid"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1403
    :goto_22
    const-string v1, "setScanSsid"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1407
    :goto_27
    monitor-exit v0

    return v2

    .line 1408
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setSelectedRcoi(J)Z
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 3711
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3713
    :try_start_b
    const-string v2, "setSelectedRcoi"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_18

    .line 3714
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_b .. :try_end_15} :catchall_16

    return v3

    :catchall_16
    move-exception p0

    goto :goto_34

    .line 3718
    :cond_18
    :try_start_18
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    .line 3719
    invoke-static {p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->rcoiToByteArray(J)[B

    move-result-object p1

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setRoamingConsortiumSelection([B)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_21} :catch_25
    .catch Landroid/os/ServiceSpecificException; {:try_start_18 .. :try_end_21} :catch_23
    .catchall {:try_start_18 .. :try_end_21} :catchall_16

    .line 3720
    :try_start_21
    monitor-exit v0

    return v1

    :catch_23
    move-exception p1

    goto :goto_27

    :catch_25
    move-exception p1

    goto :goto_2d

    .line 3724
    :goto_27
    const-string p2, "setSelectedRcoi"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_32

    .line 3722
    :goto_2d
    const-string p2, "setSelectedRcoi"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3726
    :goto_32
    monitor-exit v0

    return v3

    .line 3727
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_21 .. :try_end_35} :catchall_16

    throw p0
.end method

.method private setSsid([B)Z
    .registers 5

    .line 1307
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1309
    :try_start_3
    const-string v1, "setSsid"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1310
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_30

    .line 1313
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setSsid([B)V

    .line 1314
    const-string p1, "SupplicantStaNetworkHalAidlImpl"

    const-string v1, "Successfully set SSID"

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_21
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1c} :catch_1f
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    const/4 p0, 0x1

    .line 1315
    :try_start_1d
    monitor-exit v0

    return p0

    :catch_1f
    move-exception p1

    goto :goto_23

    :catch_21
    move-exception p1

    goto :goto_29

    .line 1319
    :goto_23
    const-string v1, "setSsid"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2e

    .line 1317
    :goto_29
    const-string v1, "setSsid"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1321
    :goto_2e
    monitor-exit v0

    return v2

    .line 1322
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_1d .. :try_end_31} :catchall_e

    throw p0
.end method

.method private setUpdateIdentifier(I)Z
    .registers 5

    .line 1757
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1759
    :try_start_3
    const-string v1, "setUpdateIdentifier"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1760
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1763
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setUpdateIdentifier(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1764
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1768
    :goto_1c
    const-string v1, "setUpdateIdentifier"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1766
    :goto_22
    const-string v1, "setUpdateIdentifier"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1770
    :goto_27
    monitor-exit v0

    return v2

    .line 1771
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setVendorData(Ljava/util/List;)Z
    .registers 5

    .line 3798
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3800
    :try_start_3
    const-string v1, "setVendorData"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3801
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_41

    :cond_10
    const/4 v1, 0x3

    .line 3804
    :try_start_11
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->isServiceVersionIsAtLeast(I)Z

    move-result v1
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_15} :catch_30
    .catch Landroid/os/ServiceSpecificException; {:try_start_11 .. :try_end_15} :catch_2e
    .catchall {:try_start_11 .. :try_end_15} :catchall_e

    if-nez v1, :cond_19

    .line 3805
    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_e

    return v2

    :cond_19
    if-eqz p1, :cond_32

    .line 3807
    :try_start_1b
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_22

    goto :goto_32

    .line 3810
    :cond_22
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    .line 3811
    invoke-static {p1}, Lcom/android/server/wifi/util/HalAidlUtil;->frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    move-result-object p1

    .line 3810
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setVendorData([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_2b} :catch_30
    .catch Landroid/os/ServiceSpecificException; {:try_start_1b .. :try_end_2b} :catch_2e
    .catchall {:try_start_1b .. :try_end_2b} :catchall_e

    const/4 p0, 0x1

    .line 3812
    :try_start_2c
    monitor-exit v0

    return p0

    :catch_2e
    move-exception p1

    goto :goto_34

    :catch_30
    move-exception p1

    goto :goto_3a

    .line 3808
    :cond_32
    :goto_32
    monitor-exit v0

    return v2

    .line 3816
    :goto_34
    const-string v1, "setVendorData"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_3f

    .line 3814
    :goto_3a
    const-string v1, "setVendorData"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3818
    :goto_3f
    monitor-exit v0

    return v2

    .line 3819
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_2c .. :try_end_42} :catchall_e

    throw p0
.end method

.method private setWapiCertSuite(Ljava/lang/String;)Z
    .registers 5

    .line 1781
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1783
    :try_start_3
    const-string v1, "setWapiCertSuite"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1784
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1787
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setWapiCertSuite(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1788
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1792
    :goto_1c
    const-string v1, "setWapiCertSuite"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1790
    :goto_22
    const-string v1, "setWapiCertSuite"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1794
    :goto_27
    monitor-exit v0

    return v2

    .line 1795
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setWepKey(I[B)Z
    .registers 6

    .line 1680
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1682
    :try_start_3
    const-string v1, "setWepKey"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1683
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1686
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setWepKey(I[B)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1687
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1691
    :goto_1c
    const-string p2, "setWepKey"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1689
    :goto_22
    const-string p2, "setWepKey"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1693
    :goto_27
    monitor-exit v0

    return v2

    .line 1694
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setWepTxKeyIdx(I)Z
    .registers 5

    .line 1705
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1707
    :try_start_3
    const-string v1, "setWepTxKeyIdx"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1708
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1711
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setWepTxKeyIdx(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1712
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1716
    :goto_1c
    const-string v1, "setWepTxKeyIdx"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1714
    :goto_22
    const-string v1, "setWepTxKeyIdx"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1718
    :goto_27
    monitor-exit v0

    return v2

    .line 1719
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private static supplicantToWifiConfigurationEapMethod(I)I
    .registers 3

    packed-switch p0, :pswitch_data_28

    .line 1151
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invalid eap method value from supplicant: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaNetworkHalAidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_18
    const/4 p0, 0x7

    return p0

    :pswitch_1a
    const/4 p0, 0x6

    return p0

    :pswitch_1c
    const/4 p0, 0x5

    return p0

    :pswitch_1e
    const/4 p0, 0x4

    return p0

    :pswitch_20
    const/4 p0, 0x3

    return p0

    :pswitch_22
    const/4 p0, 0x2

    return p0

    :pswitch_24
    const/4 p0, 0x1

    return p0

    :pswitch_26
    const/4 p0, 0x0

    return p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
    .end packed-switch
.end method

.method private static supplicantToWifiConfigurationEapPhase2Method(I)I
    .registers 3

    packed-switch p0, :pswitch_data_28

    .line 1175
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid eap phase2 method value from supplicant: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaNetworkHalAidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_18
    const/4 p0, 0x7

    return p0

    :pswitch_1a
    const/4 p0, 0x6

    return p0

    :pswitch_1c
    const/4 p0, 0x5

    return p0

    :pswitch_1e
    const/4 p0, 0x4

    return p0

    :pswitch_20
    const/4 p0, 0x3

    return p0

    :pswitch_22
    const/4 p0, 0x2

    return p0

    :pswitch_24
    const/4 p0, 0x1

    return p0

    :pswitch_26
    const/4 p0, 0x0

    return p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
    .end packed-switch
.end method

.method private static wifiConfigurationToSupplicantAuthAlgMask(Ljava/util/BitSet;)I
    .registers 4

    const/4 v0, 0x0

    .line 1004
    invoke-virtual {p0, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    :goto_5
    const/4 v2, -0x1

    if-eq v1, v2, :cond_2c

    if-eqz v1, :cond_23

    const/4 v2, 0x1

    if-eq v1, v2, :cond_20

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1d

    const/4 v2, 0x3

    if-ne v1, v2, :cond_16

    or-int/lit8 v0, v0, 0x10

    goto :goto_25

    .line 1020
    :cond_16
    const-string p0, "Invalid authAlgMask bit in wificonfig: "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_1d
    or-int/lit8 v0, v0, 0x4

    goto :goto_25

    :cond_20
    or-int/lit8 v0, v0, 0x2

    goto :goto_25

    :cond_23
    or-int/lit8 v0, v0, 0x1

    :goto_25
    add-int/lit8 v1, v1, 0x1

    .line 1005
    invoke-virtual {p0, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    goto :goto_5

    :cond_2c
    return v0
.end method

.method private static wifiConfigurationToSupplicantEapMethod(I)I
    .registers 3

    packed-switch p0, :pswitch_data_28

    .line 1200
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid eap method value from WifiConfiguration: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaNetworkHalAidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_18
    const/4 p0, 0x7

    return p0

    :pswitch_1a
    const/4 p0, 0x6

    return p0

    :pswitch_1c
    const/4 p0, 0x5

    return p0

    :pswitch_1e
    const/4 p0, 0x4

    return p0

    :pswitch_20
    const/4 p0, 0x3

    return p0

    :pswitch_22
    const/4 p0, 0x2

    return p0

    :pswitch_24
    const/4 p0, 0x1

    return p0

    :pswitch_26
    const/4 p0, 0x0

    return p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
    .end packed-switch
.end method

.method private static wifiConfigurationToSupplicantEapPhase2Method(I)I
    .registers 3

    packed-switch p0, :pswitch_data_28

    .line 1224
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid eap phase2 method value from WifiConfiguration: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaNetworkHalAidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_18
    const/4 p0, 0x7

    return p0

    :pswitch_1a
    const/4 p0, 0x6

    return p0

    :pswitch_1c
    const/4 p0, 0x5

    return p0

    :pswitch_1e
    const/4 p0, 0x4

    return p0

    :pswitch_20
    const/4 p0, 0x3

    return p0

    :pswitch_22
    const/4 p0, 0x2

    return p0

    :pswitch_24
    const/4 p0, 0x1

    return p0

    :pswitch_26
    const/4 p0, 0x0

    return p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
    .end packed-switch
.end method

.method private wifiConfigurationToSupplicantGroupCipherMask(Ljava/util/BitSet;)I
    .registers 7

    .line 1028
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1030
    :try_start_4
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v2

    :goto_8
    const/4 v3, -0x1

    if-eq v2, v3, :cond_57

    packed-switch v2, :pswitch_data_5c

    .line 1062
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid GroupCipherMask bit in wificonfig: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_25
    move-exception p0

    goto :goto_59

    :pswitch_27
    or-int/lit8 v1, v1, 0x40

    goto :goto_50

    :pswitch_2a
    or-int/lit16 v1, v1, 0x80

    goto :goto_50

    .line 1049
    :pswitch_2d
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mAdvanceKeyMgmtFeatures:Ljava/util/BitSet;

    const/16 v4, 0x1c

    invoke-virtual {v3, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-nez v3, :cond_3f

    .line 1050
    const-string v3, "SupplicantStaNetworkHalAidlImpl"

    const-string v4, "Ignore unsupported GCMP_256 cipher."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_50

    :cond_3f
    or-int/lit16 v1, v1, 0x100

    goto :goto_50

    :pswitch_42
    or-int/lit16 v1, v1, 0x4000

    goto :goto_50

    :pswitch_45
    or-int/lit8 v1, v1, 0x10

    goto :goto_50

    :pswitch_48
    or-int/lit8 v1, v1, 0x8

    goto :goto_50

    :pswitch_4b
    or-int/lit8 v1, v1, 0x4

    goto :goto_50

    :pswitch_4e
    or-int/lit8 v1, v1, 0x2

    :goto_50
    add-int/lit8 v2, v2, 0x1

    .line 1031
    invoke-virtual {p1, v2}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v2

    goto :goto_8

    .line 1066
    :cond_57
    monitor-exit v0

    return v1

    .line 1067
    :goto_59
    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_4 .. :try_end_5a} :catchall_25

    throw p0

    nop

    :pswitch_data_5c
    .packed-switch 0x0
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
    .end packed-switch
.end method

.method private static wifiConfigurationToSupplicantGroupMgmtCipherMask(Ljava/util/BitSet;)I
    .registers 4

    const/4 v0, 0x0

    .line 1074
    invoke-virtual {p0, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    :goto_5
    const/4 v2, -0x1

    if-eq v1, v2, :cond_26

    if-eqz v1, :cond_1d

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1a

    const/4 v2, 0x2

    if-ne v1, v2, :cond_13

    or-int/lit16 v0, v0, 0x1000

    goto :goto_1f

    .line 1087
    :cond_13
    const-string p0, "Invalid GroupMgmtCipherMask bit in wificonfig: "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_1a
    or-int/lit16 v0, v0, 0x800

    goto :goto_1f

    :cond_1d
    or-int/lit16 v0, v0, 0x2000

    :goto_1f
    add-int/lit8 v1, v1, 0x1

    .line 1075
    invoke-virtual {p0, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    goto :goto_5

    :cond_26
    return v0
.end method

.method private static wifiConfigurationToSupplicantKeyMgmtMask(Ljava/util/BitSet;)I
    .registers 4

    const/4 v0, 0x0

    .line 911
    invoke-virtual {p0, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    :goto_5
    const/4 v2, -0x1

    if-eq v1, v2, :cond_4d

    packed-switch v1, :pswitch_data_4e

    .line 967
    :pswitch_b
    const-string p0, "Invalid protoMask bit in keyMgmt: "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :pswitch_12
    const/high16 v2, 0x800000

    :goto_14
    or-int/2addr v0, v2

    goto :goto_46

    :pswitch_16
    const/high16 v2, 0x80000

    goto :goto_14

    :pswitch_19
    const/high16 v2, 0x40000

    goto :goto_14

    :pswitch_1c
    or-int/lit16 v0, v0, 0x2000

    goto :goto_46

    :pswitch_1f
    or-int/lit16 v0, v0, 0x1000

    goto :goto_46

    :pswitch_22
    or-int/lit16 v0, v0, 0x80

    goto :goto_46

    :pswitch_25
    or-int/lit16 v0, v0, 0x100

    goto :goto_46

    :pswitch_28
    const/high16 v2, 0x20000

    goto :goto_14

    :pswitch_2b
    const/high16 v2, 0x400000

    goto :goto_14

    :pswitch_2e
    or-int/lit16 v0, v0, 0x400

    goto :goto_46

    :pswitch_31
    or-int/lit8 v0, v0, 0x20

    goto :goto_46

    :pswitch_34
    or-int/lit8 v0, v0, 0x40

    goto :goto_46

    :pswitch_37
    const v2, 0x8000

    goto :goto_14

    :pswitch_3b
    or-int/lit8 v0, v0, 0x8

    goto :goto_46

    :pswitch_3e
    or-int/lit8 v0, v0, 0x1

    goto :goto_46

    :pswitch_41
    or-int/lit8 v0, v0, 0x2

    goto :goto_46

    :pswitch_44
    or-int/lit8 v0, v0, 0x4

    :goto_46
    add-int/lit8 v1, v1, 0x1

    .line 912
    invoke-virtual {p0, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    goto :goto_5

    :cond_4d
    return v0

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_b
        :pswitch_37
        :pswitch_34
        :pswitch_31
        :pswitch_2e
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_12
    .end packed-switch
.end method

.method private wifiConfigurationToSupplicantPairwiseCipherMask(Ljava/util/BitSet;)I
    .registers 7

    .line 1095
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1097
    :try_start_4
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v2

    :goto_8
    const/4 v3, -0x1

    if-eq v2, v3, :cond_5f

    if-eqz v2, :cond_56

    const/4 v3, 0x1

    if-eq v2, v3, :cond_53

    const/4 v3, 0x2

    if-eq v2, v3, :cond_50

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3b

    const/4 v3, 0x4

    if-eq v2, v3, :cond_38

    const/4 v3, 0x5

    if-ne v2, v3, :cond_1f

    or-int/lit8 v1, v1, 0x40

    goto :goto_58

    .line 1123
    :cond_1f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid pairwiseCipherMask bit in wificonfig: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_36
    move-exception p0

    goto :goto_61

    :cond_38
    or-int/lit16 v1, v1, 0x80

    goto :goto_58

    .line 1110
    :cond_3b
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mAdvanceKeyMgmtFeatures:Ljava/util/BitSet;

    const/16 v4, 0x1c

    invoke-virtual {v3, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-nez v3, :cond_4d

    .line 1111
    const-string v3, "SupplicantStaNetworkHalAidlImpl"

    const-string v4, "Ignore unsupporting GCMP_256 cipher."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_58

    :cond_4d
    or-int/lit16 v1, v1, 0x100

    goto :goto_58

    :cond_50
    or-int/lit8 v1, v1, 0x10

    goto :goto_58

    :cond_53
    or-int/lit8 v1, v1, 0x8

    goto :goto_58

    :cond_56
    or-int/lit8 v1, v1, 0x1

    :goto_58
    add-int/lit8 v2, v2, 0x1

    .line 1098
    invoke-virtual {p1, v2}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v2

    goto :goto_8

    .line 1127
    :cond_5f
    monitor-exit v0

    return v1

    .line 1128
    :goto_61
    monitor-exit v0
    :try_end_62
    .catchall {:try_start_4 .. :try_end_62} :catchall_36

    throw p0
.end method

.method private static wifiConfigurationToSupplicantProtoMask(Ljava/util/BitSet;Lcom/android/server/wifi/WifiGlobals;Z)I
    .registers 6

    const/4 v0, 0x0

    .line 977
    invoke-virtual {p0, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    :goto_5
    const/4 v2, -0x1

    if-eq v1, v2, :cond_34

    if-eqz v1, :cond_23

    const/4 v2, 0x1

    if-eq v1, v2, :cond_20

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1d

    const/4 v2, 0x3

    if-ne v1, v2, :cond_16

    or-int/lit8 v0, v0, 0x4

    goto :goto_2d

    .line 995
    :cond_16
    const-string p0, "Invalid protoMask bit in wificonfig: "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_1d
    or-int/lit8 v0, v0, 0x8

    goto :goto_2d

    :cond_20
    or-int/lit8 v0, v0, 0x2

    goto :goto_2d

    :cond_23
    if-nez p2, :cond_2b

    .line 981
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->isWpaPersonalDeprecated()Z

    move-result v2

    if-nez v2, :cond_2d

    :cond_2b
    or-int/lit8 v0, v0, 0x1

    :cond_2d
    :goto_2d
    add-int/lit8 v1, v1, 0x1

    .line 978
    invoke-virtual {p0, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    goto :goto_5

    :cond_34
    return v0
.end method


# virtual methods
.method public disable()Z
    .registers 5

    .line 3020
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3022
    :try_start_3
    const-string v1, "disable"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3023
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 3026
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->disable()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 3027
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v1

    goto :goto_1c

    :catch_1a
    move-exception v1

    goto :goto_22

    .line 3031
    :goto_1c
    const-string v3, "disable"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 3029
    :goto_22
    const-string v3, "disable"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3033
    :goto_27
    monitor-exit v0

    return v2

    .line 3034
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public enable(Z)Z
    .registers 5

    .line 2995
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2997
    :try_start_3
    const-string v1, "enable"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2998
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 3001
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->enable(Z)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 3002
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 3006
    :goto_1c
    const-string v1, "enable"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 3004
    :goto_22
    const-string v1, "enable"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3008
    :goto_27
    monitor-exit v0

    return v2

    .line 3009
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method enableVerboseLogging(ZZ)V
    .registers 3

    .line 187
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p2

    .line 188
    :try_start_3
    iput-boolean p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mVerboseLoggingEnabled:Z

    .line 189
    monitor-exit p2

    return-void

    :catchall_7
    move-exception p0

    monitor-exit p2
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public fetchEapAnonymousIdentity()Ljava/lang/String;
    .registers 3

    .line 2720
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2721
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getEapAnonymousIdentity()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 p0, 0x0

    .line 2722
    monitor-exit v0

    return-object p0

    :catchall_c
    move-exception p0

    goto :goto_16

    .line 2724
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mEapAnonymousIdentity:[B

    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->stringFromByteArray([B)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2725
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_c

    throw p0
.end method

.method public getNetworkId()I
    .registers 3

    .line 1258
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1259
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getId()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 p0, -0x1

    .line 1260
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_12

    .line 1262
    :cond_e
    iget p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mNetworkId:I

    monitor-exit v0

    return p0

    .line 1263
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_c

    throw p0
.end method

.method public loadWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Ljava/util/Map;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 203
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p1, :cond_b

    .line 205
    :try_start_6
    monitor-exit v0

    return v1

    :catchall_8
    move-exception p0

    goto/16 :goto_16d

    :cond_b
    const/4 v2, 0x0

    .line 208
    iput-object v2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 209
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getSsid()Z

    move-result v3

    if-eqz v3, :cond_164

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mSsid:[B

    invoke-static {v3}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([B)Z

    move-result v3

    if-nez v3, :cond_164

    .line 210
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mSsid:[B

    invoke-static {v3}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    const/4 v3, -0x1

    .line 216
    iput v3, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 217
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getId()Z

    move-result v4

    if-eqz v4, :cond_15b

    .line 218
    iget v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mNetworkId:I

    iput v4, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 224
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionBSSID(Ljava/lang/String;)V

    .line 225
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getBssid()Z

    move-result v4

    if-eqz v4, :cond_57

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mBssid:[B

    invoke-static {v4}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([B)Z

    move-result v4

    if-nez v4, :cond_57

    .line 226
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mBssid:[B

    .line 227
    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v5

    .line 226
    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionBSSID(Ljava/lang/String;)V

    .line 230
    :cond_57
    iput-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 231
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getScanSsid()Z

    move-result v4

    if-eqz v4, :cond_63

    .line 232
    iget-boolean v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mScanSsid:Z

    iput-boolean v4, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 235
    :cond_63
    iput-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    .line 236
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getRequirePmf()Z

    move-result v4

    if-eqz v4, :cond_6f

    .line 237
    iget-boolean v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mRequirePmf:Z

    iput-boolean v4, p1, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    .line 240
    :cond_6f
    iput v3, p1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    .line 241
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getWepTxKeyIdx()Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 242
    iget v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWepTxKeyIdx:I

    iput v3, p1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    :cond_7b
    move v3, v1

    :goto_7c
    const/4 v4, 0x4

    if-ge v3, v4, :cond_a2

    .line 245
    iget-object v4, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aput-object v2, v4, v3

    .line 246
    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getWepKey(I)Z

    move-result v4

    if-eqz v4, :cond_9f

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWepKey:[B

    invoke-static {v4}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([B)Z

    move-result v4

    if-nez v4, :cond_9f

    .line 247
    iget-object v4, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWepKey:[B

    .line 248
    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v5

    .line 247
    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->bytesToHexOrQuotedString(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    :cond_9f
    add-int/lit8 v3, v3, 0x1

    goto :goto_7c

    .line 253
    :cond_a2
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getKeyMgmt()Z

    move-result v3

    if-eqz v3, :cond_cc

    .line 254
    iget v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mKeyMgmtMask:I

    invoke-static {v3}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantToWifiConfigurationKeyMgmtMask(I)Ljava/util/BitSet;

    move-result-object v3

    .line 256
    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->removeFastTransitionFlags(Ljava/util/BitSet;)Ljava/util/BitSet;

    move-result-object v3

    .line 257
    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->removeSha256KeyMgmtFlags(Ljava/util/BitSet;)Ljava/util/BitSet;

    move-result-object v3

    .line 258
    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->removePskSaeUpgradableTypeFlags(Ljava/util/BitSet;)Ljava/util/BitSet;

    move-result-object v3

    .line 259
    invoke-virtual {p1, v3}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Ljava/util/BitSet;)V

    const/16 v4, 0xf

    .line 261
    invoke-virtual {v3, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v4

    const/16 v5, 0x10

    .line 262
    invoke-virtual {v3, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    .line 260
    invoke-virtual {p1, v4, v3}, Landroid/net/wifi/WifiConfiguration;->enableFils(ZZ)V

    .line 266
    :cond_cc
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v3

    .line 269
    iput-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 270
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getPskPassphrase()Z

    move-result v2

    if-eqz v2, :cond_f3

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mPskPassphrase:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f3

    const/4 v2, 0x7

    .line 271
    invoke-virtual {v3, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2
    :try_end_e5
    .catchall {:try_start_6 .. :try_end_e5} :catchall_8

    .line 274
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mPskPassphrase:Ljava/lang/String;

    if-eqz v2, :cond_ec

    .line 272
    :try_start_e9
    iput-object v4, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_109

    .line 274
    :cond_ec
    invoke-static {v4}, Lcom/android/server/wifi/util/NativeUtil;->addEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_109

    .line 276
    :cond_f3
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getPsk()Z

    move-result v2

    if-eqz v2, :cond_109

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mPsk:[B

    invoke-static {v2}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([B)Z

    move-result v2

    if-nez v2, :cond_109

    .line 277
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mPsk:[B

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 281
    :cond_109
    :goto_109
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getIdStr()Z

    move-result v2

    if-eqz v2, :cond_121

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mIdStr:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_121

    .line 282
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mIdStr:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->parseNetworkExtra(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 283
    invoke-interface {p2, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_128

    .line 285
    :cond_121
    const-string p2, "SupplicantStaNetworkHalAidlImpl"

    const-string v2, "getIdStr failed or empty"

    invoke-static {p2, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_128
    const/16 p2, 0x8

    .line 289
    invoke-virtual {v3, p2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_151

    .line 290
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-nez v2, :cond_136

    .line 291
    monitor-exit v0

    return v1

    .line 293
    :cond_136
    invoke-virtual {v2, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    .line 296
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getWapiCertSuite()Z

    move-result p2

    if-eqz p2, :cond_14e

    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWapiCertSuite:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_14e

    .line 297
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWapiCertSuite:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setWapiCertSuite(Ljava/lang/String;)V

    :cond_14e
    const/4 p0, 0x1

    .line 299
    monitor-exit v0

    return p0

    .line 301
    :cond_151
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->loadWifiEnterpriseConfig(Ljava/lang/String;Landroid/net/wifi/WifiEnterpriseConfig;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 220
    :cond_15b
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "getId failed"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    monitor-exit v0

    return v1

    .line 212
    :cond_164
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to read ssid"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    monitor-exit v0

    return v1

    .line 302
    :goto_16d
    monitor-exit v0
    :try_end_16e
    .catchall {:try_start_e9 .. :try_end_16e} :catchall_8

    throw p0
.end method

.method protected logCallback(Ljava/lang/String;)V
    .registers 5

    .line 3498
    const-string v0, "ISupplicantStaNetworkCallback."

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3499
    :try_start_5
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_22

    .line 3500
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " received"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_22

    :catchall_20
    move-exception p0

    goto :goto_24

    .line 3502
    :cond_22
    :goto_22
    monitor-exit v1

    return-void

    :goto_24
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_20

    throw p0
.end method

.method public saveWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 13

    .line 314
    const-string v0, "The target security params: "

    const-string v1, "failed to set BSSID: "

    const-string v2, "failed to set SSID: "

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    const/4 v4, 0x0

    if-nez p1, :cond_11

    .line 316
    :try_start_c
    monitor-exit v3

    return v4

    :catchall_e
    move-exception p0

    goto/16 :goto_3d1

    .line 319
    :cond_11
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isWifi7Enabled()Z

    move-result v5

    const/4 v6, 0x3

    if-nez v5, :cond_2d

    invoke-direct {p0, v6}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->isServiceVersionIsAtLeast(I)Z

    move-result v5

    if-eqz v5, :cond_2d

    .line 320
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->disableEht()Z

    move-result v5

    if-nez v5, :cond_2d

    .line 321
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to disable EHT (Wi-Fi 7)"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    monitor-exit v3

    return v4

    .line 326
    :cond_2d
    iget-object v5, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz v5, :cond_52

    .line 327
    invoke-static {v5}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v5

    .line 328
    invoke-virtual {v5}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setSsid([B)Z

    move-result v7

    if-nez v7, :cond_52

    .line 329
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    monitor-exit v3

    return v4

    .line 334
    :cond_52
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_71

    .line 336
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v5

    .line 337
    invoke-direct {p0, v5}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setBssid([B)Z

    move-result v5

    if-nez v5, :cond_71

    .line 338
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    monitor-exit v3

    return v4

    .line 343
    :cond_71
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setScanSsid(Z)Z

    move-result v1

    if-nez v1, :cond_98

    .line 344
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": failed to set hiddenSSID: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    monitor-exit v3

    return v4

    .line 348
    :cond_98
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    .line 349
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    if-nez v1, :cond_ab

    .line 351
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "No available security params."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    monitor-exit v3

    return v4

    .line 354
    :cond_ab
    const-string v2, "SupplicantStaNetworkHalAidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isRequirePmf()Z

    move-result v0

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 356
    invoke-static {p1, v0, v2}, Lcom/android/server/wifi/util/NativeUtil;->getOptimalPmfSettingForConfig(Landroid/net/wifi/WifiConfiguration;ZLcom/android/server/wifi/WifiGlobals;)Z

    move-result v0

    .line 359
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setRequirePmf(Z)Z

    move-result v0

    if-nez v0, :cond_eb

    .line 360
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": failed to set requirePMF: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p1, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    monitor-exit v3

    return v4

    .line 364
    :cond_eb
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedKeyManagement()Ljava/util/BitSet;

    move-result-object v0

    .line 365
    invoke-virtual {v0}, Ljava/util/BitSet;->cardinality()I

    move-result v2

    if-eqz v2, :cond_142

    .line 367
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->addPskSaeUpgradableTypeFlagsIfSupported(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;)Ljava/util/BitSet;

    move-result-object v0

    .line 370
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->addFastTransitionFlags(Ljava/util/BitSet;)Ljava/util/BitSet;

    move-result-object v0

    .line 372
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->addSha256KeyMgmtFlags(Ljava/util/BitSet;)Ljava/util/BitSet;

    move-result-object v0

    .line 373
    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->wifiConfigurationToSupplicantKeyMgmtMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setKeyMgmt(I)Z

    move-result v2

    if-nez v2, :cond_114

    .line 374
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set Key Management"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    monitor-exit v3

    return v4

    :cond_114
    const/16 v2, 0xa

    .line 378
    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_12b

    .line 379
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->saveSuiteBConfig(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-nez v2, :cond_12b

    .line 380
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set Suite-B-192 configuration"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    monitor-exit v3

    return v4

    :cond_12b
    const/16 v2, 0x11

    .line 384
    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_142

    .line 385
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->saveDppConnectionConfig(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-nez v2, :cond_142

    .line 386
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set DPP connection params"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    monitor-exit v3

    return v4

    .line 391
    :cond_142
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedProtocols()Ljava/util/BitSet;

    move-result-object v2

    .line 392
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v5

    if-eqz v5, :cond_165

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 394
    invoke-static {p1}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForEnterpriseNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v7

    .line 393
    invoke-static {v2, v5, v7}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->wifiConfigurationToSupplicantProtoMask(Ljava/util/BitSet;Lcom/android/server/wifi/WifiGlobals;Z)I

    move-result v2

    .line 392
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setProto(I)Z

    move-result v2

    if-nez v2, :cond_165

    .line 395
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set Security Protocol"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    monitor-exit v3

    return v4

    .line 399
    :cond_165
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedAuthAlgorithms()Ljava/util/BitSet;

    move-result-object v2

    .line 400
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v5

    if-eqz v5, :cond_182

    .line 401
    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->wifiConfigurationToSupplicantAuthAlgMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setAuthAlg(I)Z

    move-result v2

    if-nez v2, :cond_182

    .line 403
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set AuthAlgorithm"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    monitor-exit v3

    return v4

    .line 408
    :cond_182
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedGroupCiphers()Ljava/util/BitSet;

    move-result-object v2

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 407
    invoke-static {p1, v2, v5}, Lcom/android/server/wifi/util/NativeUtil;->getOptimalGroupCiphersForConfig(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Lcom/android/server/wifi/WifiGlobals;)Ljava/util/BitSet;

    move-result-object v2

    .line 409
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v5

    if-eqz v5, :cond_1a5

    .line 410
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->wifiConfigurationToSupplicantGroupCipherMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setGroupCipher(I)Z

    move-result v2

    if-nez v2, :cond_1a5

    .line 412
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set Group Cipher"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    monitor-exit v3

    return v4

    .line 417
    :cond_1a5
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedPairwiseCiphers()Ljava/util/BitSet;

    move-result-object v2

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 416
    invoke-static {p1, v2, v5}, Lcom/android/server/wifi/util/NativeUtil;->getOptimalPairwiseCiphersForConfig(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Lcom/android/server/wifi/WifiGlobals;)Ljava/util/BitSet;

    move-result-object v2

    .line 418
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v5

    if-eqz v5, :cond_1c8

    .line 419
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->wifiConfigurationToSupplicantPairwiseCipherMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setPairwiseCipher(I)Z

    move-result v2

    if-nez v2, :cond_1c8

    .line 421
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set PairwiseCipher"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    monitor-exit v3

    return v4

    .line 427
    :cond_1c8
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    const/16 v5, 0x8

    const/4 v7, 0x1

    if-eqz v2, :cond_248

    const/4 v2, 0x7

    .line 428
    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2
    :try_end_1d4
    .catchall {:try_start_c .. :try_end_1d4} :catchall_e

    .line 433
    iget-object v8, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    if-eqz v2, :cond_1e7

    .line 429
    :try_start_1d8
    invoke-direct {p0, v8}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setPskPassphrase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_248

    .line 430
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set wapi psk passphrase"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    monitor-exit v3

    return v4

    .line 433
    :cond_1e7
    const-string v2, "\""

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_225

    .line 434
    invoke-virtual {v0, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_20a

    .line 436
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 437
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 436
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setSaePassword(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_20a

    .line 438
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set sae password"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 439
    monitor-exit v3

    return v4

    .line 442
    :cond_20a
    invoke-virtual {v0, v7}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_248

    .line 443
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 444
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 443
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setPskPassphrase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_248

    .line 445
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set psk passphrase"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    monitor-exit v3

    return v4

    .line 450
    :cond_225
    invoke-virtual {v0, v7}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-nez v2, :cond_233

    .line 451
    invoke-virtual {v0, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_233

    .line 452
    monitor-exit v3

    return v4

    .line 454
    :cond_233
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setPsk([B)Z

    move-result v2

    if-nez v2, :cond_248

    .line 455
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set psk"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    monitor-exit v3

    return v4

    .line 462
    :cond_248
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    if-eqz v2, :cond_281

    move v2, v4

    move v8, v2

    .line 463
    :goto_24e
    iget-object v9, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    array-length v10, v9

    if-ge v2, v10, :cond_282

    .line 464
    aget-object v9, v9, v2

    if-eqz v9, :cond_27e

    .line 466
    invoke-static {v9}, Lcom/android/server/wifi/util/NativeUtil;->hexOrQuotedStringToBytes(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v8

    .line 465
    invoke-static {v8}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v8

    invoke-direct {p0, v2, v8}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setWepKey(I[B)Z

    move-result v8

    if-nez v8, :cond_27d

    .line 467
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "failed to set wep_key "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    monitor-exit v3

    return v4

    :cond_27d
    move v8, v7

    :cond_27e
    add-int/lit8 v2, v2, 0x1

    goto :goto_24e

    :cond_281
    move v8, v4

    :cond_282
    if-eqz v8, :cond_2a6

    .line 476
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setWepTxKeyIdx(I)Z

    move-result v2

    if-nez v2, :cond_2a6

    .line 477
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "failed to set wep_tx_keyidx: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    monitor-exit v3

    return v4

    .line 482
    :cond_2a6
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 483
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v8

    if-eqz v8, :cond_2cd

    .line 484
    const-string v8, "fqdn"

    iget-object v9, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-interface {v2, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 486
    iget-object v8, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v8}, Landroid/net/wifi/WifiEnterpriseConfig;->getSelectedRcoi()J

    move-result-wide v8

    invoke-direct {p0, v8, v9}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setSelectedRcoi(J)Z

    move-result v8

    if-nez v8, :cond_2cd

    .line 487
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set selected RCOI"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    monitor-exit v3

    return v4

    .line 491
    :cond_2cd
    const-string v8, "configKey"

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 492
    const-string v8, "creatorUid"

    iget v9, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 493
    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->createNetworkExtra(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setIdStr(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2f4

    .line 494
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set id string"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    monitor-exit v3

    return v4

    .line 498
    :cond_2f4
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    if-eqz v2, :cond_30d

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    .line 499
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setUpdateIdentifier(I)Z

    move-result v2

    if-nez v2, :cond_30d

    .line 500
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set update identifier"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    monitor-exit v3

    return v4

    .line 504
    :cond_30d
    invoke-virtual {v0, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_346

    .line 513
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeH2eSupported()Z

    move-result v0

    if-nez v0, :cond_32a

    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isSaeH2eOnlyMode()Z

    move-result v0

    if-eqz v0, :cond_32a

    .line 514
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "This device does not support SAE H2E."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    monitor-exit v3

    return v4

    .line 517
    :cond_32a
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeH2eSupported()Z

    move-result v0

    .line 520
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isSaeH2eOnlyMode()Z

    move-result v1

    if-eqz v1, :cond_337

    const/4 v0, 0x2

    .line 523
    :cond_337
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setSaeH2eMode(B)Z

    move-result v0

    if-nez v0, :cond_346

    .line 524
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "failed to set H2E preference."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 525
    monitor-exit v3

    return v4

    .line 529
    :cond_346
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_375

    invoke-direct {p0, v6}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->isServiceVersionIsAtLeast(I)Z

    move-result v0

    if-eqz v0, :cond_375

    .line 530
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getVendorData()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_375

    .line 531
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getVendorData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_375

    .line 532
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getVendorData()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setVendorData(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_375

    .line 533
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    const-string p1, "Failed to set vendor data."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    monitor-exit v3

    return v4

    .line 537
    :cond_375
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_3c7

    .line 538
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3c7

    .line 539
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v0

    if-ne v0, v5, :cond_3bb

    .line 541
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const-string v1, "wapi_cert_suite"

    .line 542
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 543
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3b9

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setWapiCertSuite(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3b9

    .line 544
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set WAPI certificate suite: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    monitor-exit v3

    return v4

    .line 548
    :cond_3b9
    monitor-exit v3

    return v7

    .line 549
    :cond_3bb
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->saveWifiEnterpriseConfig(Ljava/lang/String;Landroid/net/wifi/WifiEnterpriseConfig;)Z

    move-result v0

    if-nez v0, :cond_3c7

    .line 550
    monitor-exit v3

    return v4

    .line 555
    :cond_3c7
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->registerNewCallback(ILjava/lang/String;)Z

    move-result p0

    monitor-exit v3

    return p0

    .line 556
    :goto_3d1
    monitor-exit v3
    :try_end_3d2
    .catchall {:try_start_1d8 .. :try_end_3d2} :catchall_e

    throw p0
.end method

.method public select()Z
    .registers 5

    .line 3043
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3045
    :try_start_3
    const-string v1, "select"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3046
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 3049
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->select()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 3050
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v1

    goto :goto_1c

    :catch_1a
    move-exception v1

    goto :goto_22

    .line 3054
    :goto_1c
    const-string v3, "select"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 3052
    :goto_22
    const-string v3, "select"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3056
    :goto_27
    monitor-exit v0

    return v2

    .line 3057
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public sendNetworkEapIdentityResponse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    .line 3295
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 3297
    :try_start_6
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArray(Ljava/lang/String;)[B

    move-result-object v3

    .line 3298
    new-array v4, v2, [B

    .line 3299
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1b

    .line 3300
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArray(Ljava/lang/String;)[B

    move-result-object v4

    goto :goto_1b

    :catchall_17
    move-exception p0

    goto :goto_3c

    :catch_19
    move-exception p0

    goto :goto_21

    .line 3302
    :cond_1b
    :goto_1b
    invoke-direct {p0, v3, v4}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->sendNetworkEapIdentityResponse([B[B)Z

    move-result p0
    :try_end_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_1f} :catch_19
    .catchall {:try_start_6 .. :try_end_1f} :catchall_17

    :try_start_1f
    monitor-exit v1

    return p0

    .line 3304
    :goto_21
    const-string v3, "SupplicantStaNetworkHalAidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3305
    monitor-exit v1

    return v2

    .line 3307
    :goto_3c
    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_1f .. :try_end_3d} :catchall_17

    throw p0
.end method

.method public sendNetworkEapSimGsmAuthFailure()Z
    .registers 5

    .line 3137
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3139
    :try_start_3
    const-string v1, "sendNetworkEapSimGsmAuthFailure"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3140
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 3143
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->sendNetworkEapSimGsmAuthFailure()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 3144
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v1

    goto :goto_1c

    :catch_1a
    move-exception v1

    goto :goto_22

    .line 3148
    :goto_1c
    const-string v3, "sendNetworkEapSimGsmAuthFailure"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 3146
    :goto_22
    const-string v3, "sendNetworkEapSimGsmAuthFailure"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3150
    :goto_27
    monitor-exit v0

    return v2

    .line 3151
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public sendNetworkEapSimGsmAuthResponse(Ljava/lang/String;)Z
    .registers 12

    .line 3067
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 3069
    :try_start_4
    sget-object v2, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->GSM_AUTH_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 3070
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 3071
    :goto_f
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    const/4 v5, 0x2

    if-eqz v4, :cond_b5

    .line 3072
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v4

    if-eq v4, v5, :cond_3a

    .line 3073
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Malformed gsm auth response params: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_32
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_32} :catch_37
    .catchall {:try_start_4 .. :try_end_32} :catchall_34

    .line 3074
    :try_start_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_34

    return v1

    :catchall_34
    move-exception p0

    goto/16 :goto_111

    :catch_37
    move-exception p0

    goto/16 :goto_f9

    .line 3076
    :cond_3a
    :try_start_3a
    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;-><init>()V

    const/16 v6, 0x8

    .line 3078
    new-array v6, v6, [B

    iput-object v6, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;->kc:[B

    const/4 v6, 0x4

    .line 3079
    new-array v6, v6, [B

    iput-object v6, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;->sres:[B

    const/4 v6, 0x1

    .line 3080
    invoke-virtual {v2, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v7

    if-eqz v7, :cond_99

    .line 3081
    array-length v8, v7

    iget-object v9, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;->kc:[B

    array-length v9, v9

    if-eq v8, v9, :cond_5c

    goto :goto_99

    .line 3085
    :cond_5c
    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v6

    if-eqz v6, :cond_7d

    .line 3086
    array-length v8, v6

    iget-object v9, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;->sres:[B

    array-length v9, v9

    if-eq v8, v9, :cond_6d

    goto :goto_7d

    .line 3090
    :cond_6d
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;->kc:[B

    array-length v8, v5

    invoke-static {v7, v1, v5, v1, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3091
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;->sres:[B

    array-length v7, v5

    invoke-static {v6, v1, v5, v1, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3092
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 3087
    :cond_7d
    :goto_7d
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid sres value: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_97
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3a .. :try_end_97} :catch_37
    .catchall {:try_start_3a .. :try_end_97} :catchall_34

    .line 3088
    :try_start_97
    monitor-exit v0
    :try_end_98
    .catchall {:try_start_97 .. :try_end_98} :catchall_34

    return v1

    .line 3082
    :cond_99
    :goto_99
    :try_start_99
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid kc value: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_99 .. :try_end_b3} :catch_37
    .catchall {:try_start_99 .. :try_end_b3} :catchall_34

    .line 3083
    :try_start_b3
    monitor-exit v0
    :try_end_b4
    .catchall {:try_start_b3 .. :try_end_b4} :catchall_34

    return v1

    .line 3095
    :cond_b5
    :try_start_b5
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x3

    if-gt v2, v4, :cond_e1

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v2, v5, :cond_c3

    goto :goto_e1

    .line 3100
    :cond_c3
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;

    move v4, v1

    .line 3101
    :goto_ca
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_db

    .line 3102
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_ca

    .line 3104
    :cond_db
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->sendNetworkEapSimGsmAuthResponse([Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimGsmAuthParams;)Z

    move-result p0
    :try_end_df
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b5 .. :try_end_df} :catch_37
    .catchall {:try_start_b5 .. :try_end_df} :catchall_34

    :try_start_df
    monitor-exit v0
    :try_end_e0
    .catchall {:try_start_df .. :try_end_e0} :catchall_34

    return p0

    .line 3096
    :cond_e1
    :goto_e1
    :try_start_e1
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Malformed gsm auth response params: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e1 .. :try_end_f7} :catch_37
    .catchall {:try_start_e1 .. :try_end_f7} :catchall_34

    .line 3097
    :try_start_f7
    monitor-exit v0

    return v1

    .line 3106
    :goto_f9
    const-string v2, "SupplicantStaNetworkHalAidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Illegal argument "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3107
    monitor-exit v0

    return v1

    .line 3109
    :goto_111
    monitor-exit v0
    :try_end_112
    .catchall {:try_start_f7 .. :try_end_112} :catchall_34

    throw p0
.end method

.method public sendNetworkEapSimUmtsAuthFailure()Z
    .registers 5

    .line 3269
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3271
    :try_start_3
    const-string v1, "sendNetworkEapSimUmtsAuthFailure"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3272
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 3275
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->sendNetworkEapSimUmtsAuthFailure()V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 3276
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v1

    goto :goto_1c

    :catch_1a
    move-exception v1

    goto :goto_22

    .line 3280
    :goto_1c
    const-string v3, "sendNetworkEapSimUmtsAuthFailure"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 3278
    :goto_22
    const-string v3, "sendNetworkEapSimUmtsAuthFailure"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3282
    :goto_27
    monitor-exit v0

    return v2

    .line 3283
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public sendNetworkEapSimUmtsAuthResponse(Ljava/lang/String;)Z
    .registers 15

    .line 3161
    const-string v0, "Illegal argument "

    const-string v1, "Malformed umts auth response params: "

    const-string v2, "Invalid ik value: "

    const-string v3, "Invalid ck value: "

    const-string v4, "Invalid res value: "

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v5

    const/4 v6, 0x0

    .line 3163
    :try_start_e
    sget-object v7, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->UMTS_AUTH_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v7, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 3164
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-eqz v8, :cond_ca

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v8

    const/4 v9, 0x3

    if-eq v8, v9, :cond_23

    goto/16 :goto_ca

    .line 3168
    :cond_23
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;-><init>()V

    const/16 v8, 0x10

    .line 3170
    new-array v10, v8, [B

    iput-object v10, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;->ik:[B

    .line 3171
    new-array v8, v8, [B

    iput-object v8, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;->ck:[B

    const/4 v8, 0x1

    .line 3172
    invoke-virtual {v7, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v10

    if-eqz v10, :cond_b3

    .line 3173
    array-length v11, v10

    iget-object v12, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;->ik:[B

    array-length v12, v12

    if-eq v11, v12, :cond_44

    goto :goto_b3

    :cond_44
    const/4 v2, 0x2

    .line 3177
    invoke-virtual {v7, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v8

    if-eqz v8, :cond_9c

    .line 3178
    array-length v11, v8

    iget-object v12, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;->ck:[B

    array-length v12, v12

    if-eq v11, v12, :cond_56

    goto :goto_9c

    .line 3182
    :cond_56
    invoke-virtual {v7, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    if-eqz v2, :cond_85

    .line 3183
    array-length v3, v2

    if-nez v3, :cond_64

    goto :goto_85

    .line 3187
    :cond_64
    array-length v3, v2

    new-array v3, v3, [B

    iput-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;->res:[B

    .line 3188
    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;->ik:[B

    array-length v4, v3

    invoke-static {v10, v6, v3, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3189
    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;->ck:[B

    array-length v4, v3

    invoke-static {v8, v6, v3, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3190
    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;->res:[B

    array-length v4, v3

    invoke-static {v2, v6, v3, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3191
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->sendNetworkEapSimUmtsAuthResponse(Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkResponseEapSimUmtsAuthParams;)Z

    move-result p0
    :try_end_7f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_7f} :catch_83
    .catchall {:try_start_e .. :try_end_7f} :catchall_81

    :try_start_7f
    monitor-exit v5
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_81

    return p0

    :catchall_81
    move-exception p0

    goto :goto_f0

    :catch_83
    move-exception p0

    goto :goto_dd

    .line 3184
    :cond_85
    :goto_85
    :try_start_85
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_85 .. :try_end_9a} :catch_83
    .catchall {:try_start_85 .. :try_end_9a} :catchall_81

    .line 3185
    :try_start_9a
    monitor-exit v5
    :try_end_9b
    .catchall {:try_start_9a .. :try_end_9b} :catchall_81

    return v6

    .line 3179
    :cond_9c
    :goto_9c
    :try_start_9c
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9c .. :try_end_b1} :catch_83
    .catchall {:try_start_9c .. :try_end_b1} :catchall_81

    .line 3180
    :try_start_b1
    monitor-exit v5
    :try_end_b2
    .catchall {:try_start_b1 .. :try_end_b2} :catchall_81

    return v6

    .line 3174
    :cond_b3
    :goto_b3
    :try_start_b3
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b3 .. :try_end_c8} :catch_83
    .catchall {:try_start_b3 .. :try_end_c8} :catchall_81

    .line 3175
    :try_start_c8
    monitor-exit v5
    :try_end_c9
    .catchall {:try_start_c8 .. :try_end_c9} :catchall_81

    return v6

    .line 3165
    :cond_ca
    :goto_ca
    :try_start_ca
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_db
    .catch Ljava/lang/IllegalArgumentException; {:try_start_ca .. :try_end_db} :catch_83
    .catchall {:try_start_ca .. :try_end_db} :catchall_81

    .line 3166
    :try_start_db
    monitor-exit v5

    return v6

    .line 3193
    :goto_dd
    const-string v1, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3194
    monitor-exit v5

    return v6

    .line 3196
    :goto_f0
    monitor-exit v5
    :try_end_f1
    .catchall {:try_start_db .. :try_end_f1} :catchall_81

    throw p0
.end method

.method public sendNetworkEapSimUmtsAutsResponse(Ljava/lang/String;)Z
    .registers 11

    .line 3225
    const-string v0, "Illegal argument "

    const-string v1, "Malformed umts auts response params: "

    const-string v2, "Invalid auts value: "

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    const/4 v4, 0x0

    .line 3227
    :try_start_a
    sget-object v5, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->UMTS_AUTS_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v5, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 3228
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_4f

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v6

    const/4 v7, 0x1

    if-eq v6, v7, :cond_1e

    goto :goto_4f

    .line 3232
    :cond_1e
    invoke-virtual {v5, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_38

    .line 3233
    array-length v6, v1

    const/16 v8, 0xe

    if-eq v6, v8, :cond_2e

    goto :goto_38

    .line 3237
    :cond_2e
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->sendNetworkEapSimUmtsAutsResponse([B)Z

    move-result p0
    :try_end_32
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_32} :catch_36
    .catchall {:try_start_a .. :try_end_32} :catchall_34

    :try_start_32
    monitor-exit v3
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_34

    return p0

    :catchall_34
    move-exception p0

    goto :goto_75

    :catch_36
    move-exception p0

    goto :goto_62

    .line 3234
    :cond_38
    :goto_38
    :try_start_38
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_38 .. :try_end_4d} :catch_36
    .catchall {:try_start_38 .. :try_end_4d} :catchall_34

    .line 3235
    :try_start_4d
    monitor-exit v3
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_34

    return v4

    .line 3229
    :cond_4f
    :goto_4f
    :try_start_4f
    const-string p0, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_60
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4f .. :try_end_60} :catch_36
    .catchall {:try_start_4f .. :try_end_60} :catchall_34

    .line 3230
    :try_start_60
    monitor-exit v3

    return v4

    .line 3239
    :goto_62
    const-string v1, "SupplicantStaNetworkHalAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3240
    monitor-exit v3

    return v4

    .line 3242
    :goto_75
    monitor-exit v3
    :try_end_76
    .catchall {:try_start_60 .. :try_end_76} :catchall_34

    throw p0
.end method

.method public setBssid(Ljava/lang/String;)Z
    .registers 6

    .line 1359
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1361
    :try_start_5
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setBssid([B)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 1363
    const-string v2, "SupplicantStaNetworkHalAidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1364
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 1366
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public setEapAnonymousIdentity([B)Z
    .registers 5

    .line 1881
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1883
    :try_start_3
    const-string v1, "setEapAnonymousIdentity"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1884
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 1887
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setEapAnonymousIdentity([B)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 1888
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 1892
    :goto_1c
    const-string v1, "setEapAnonymousIdentity"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 1890
    :goto_22
    const-string v1, "setEapAnonymousIdentity"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1894
    :goto_27
    monitor-exit v0

    return v2

    .line 1895
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public setPmkCache([B)Z
    .registers 5

    .line 3415
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3417
    :try_start_3
    const-string v1, "setPmkCache"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->checkStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3418
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 3421
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;->setPmkCache([B)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 3422
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 3426
    :goto_1c
    const-string v1, "setPmkCache"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 3424
    :goto_22
    const-string v1, "setPmkCache"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3428
    :goto_27
    monitor-exit v0

    return v2

    .line 3429
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method
