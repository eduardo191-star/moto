.class public Lcom/android/server/wifi/WifiConfigurationUtil;
.super Ljava/lang/Object;
.source "WifiConfigurationUtil.java"


# static fields
.field private static final MATCH_ALL_BSSID_PATTERN:Landroid/util/Pair;

.field private static final MATCH_NONE_BSSID_PATTERN:Landroid/util/Pair;

.field public static final PASSWORD_MASK:Ljava/lang/String; = "*"


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 90
    new-instance v0, Landroid/util/Pair;

    sget-object v1, Landroid/net/MacAddress;->BROADCAST_ADDRESS:Landroid/net/MacAddress;

    invoke-direct {v0, v1, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v0, Lcom/android/server/wifi/WifiConfigurationUtil;->MATCH_NONE_BSSID_PATTERN:Landroid/util/Pair;

    .line 92
    new-instance v0, Landroid/util/Pair;

    sget-object v1, Landroid/net/wifi/WifiManager;->ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

    sget-object v2, Landroid/net/wifi/WifiManager;->ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v0, Lcom/android/server/wifi/WifiConfigurationUtil;->MATCH_ALL_BSSID_PATTERN:Landroid/util/Pair;

    return-void
.end method

.method private static addEapUpgradableSecurityTypeIfNecessary(Landroid/net/wifi/WifiConfiguration;)V
    .registers 4

    const/4 v0, 0x3

    .line 1197
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_10

    :cond_8
    const/16 v0, 0x9

    .line 1198
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_11

    :goto_10
    return-void

    .line 1200
    :cond_11
    const-string v1, "WifiConfigurationUtil"

    const-string v2, "Add upgradable Enterprise configuration."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1201
    invoke-static {v0}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v0

    const/4 v1, 0x1

    .line 1203
    invoke-virtual {v0, v1}, Landroid/net/wifi/SecurityParams;->setIsAddedByAutoUpgrade(Z)V

    .line 1204
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->addSecurityParams(Landroid/net/wifi/SecurityParams;)V

    return-void
.end method

.method private static addOpenUpgradableSecurityTypeIfNecessary(Landroid/net/wifi/WifiConfiguration;)V
    .registers 4

    const/4 v0, 0x0

    .line 1175
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_f

    :cond_8
    const/4 v0, 0x6

    .line 1176
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_10

    :goto_f
    return-void

    .line 1178
    :cond_10
    const-string v1, "WifiConfigurationUtil"

    const-string v2, "Add upgradable OWE configuration."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1179
    invoke-static {v0}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v0

    const/4 v1, 0x1

    .line 1181
    invoke-virtual {v0, v1}, Landroid/net/wifi/SecurityParams;->setIsAddedByAutoUpgrade(Z)V

    .line 1182
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->addSecurityParams(Landroid/net/wifi/SecurityParams;)V

    return-void
.end method

.method private static addPskUpgradableSecurityTypeIfNecessary(Landroid/net/wifi/WifiConfiguration;)V
    .registers 4

    const/4 v0, 0x2

    .line 1186
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_f

    :cond_8
    const/4 v0, 0x4

    .line 1187
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_10

    :goto_f
    return-void

    .line 1189
    :cond_10
    const-string v1, "WifiConfigurationUtil"

    const-string v2, "Add upgradable SAE configuration."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1190
    invoke-static {v0}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v0

    const/4 v1, 0x1

    .line 1192
    invoke-virtual {v0, v1}, Landroid/net/wifi/SecurityParams;->setIsAddedByAutoUpgrade(Z)V

    .line 1193
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->addSecurityParams(Landroid/net/wifi/SecurityParams;)V

    return-void
.end method

.method public static addUpgradableSecurityTypeIfNecessary(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    .line 1214
    :try_start_0
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->addOpenUpgradableSecurityTypeIfNecessary(Landroid/net/wifi/WifiConfiguration;)V

    .line 1215
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->addPskUpgradableSecurityTypeIfNecessary(Landroid/net/wifi/WifiConfiguration;)V

    .line 1216
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->addEapUpgradableSecurityTypeIfNecessary(Landroid/net/wifi/WifiConfiguration;)V
    :try_end_9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_9} :catch_b

    const/4 p0, 0x1

    return p0

    .line 1218
    :catch_b
    const-string p0, "WifiConfigurationUtil"

    const-string v0, "Failed to add upgradable security type"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public static convertMultiTypeConfigsToLegacyConfigs(Ljava/util/List;Z)Ljava/util/List;
    .registers 9

    .line 1328
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_7

    return-object p0

    .line 1331
    :cond_7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1332
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 1333
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_24
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/SecurityParams;

    if-eqz p1, :cond_39

    .line 1334
    invoke-virtual {v3}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result v4

    if-nez v4, :cond_39

    goto :goto_24

    .line 1335
    :cond_39
    invoke-static {v3}, Lcom/android/server/wifi/WifiConfigurationUtil;->shouldOmitAutoUpgradeParams(Landroid/net/wifi/SecurityParams;)Z

    move-result v4

    if-eqz v4, :cond_40

    goto :goto_24

    .line 1336
    :cond_40
    new-instance v4, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v4, v1}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 1337
    invoke-virtual {v4, v3}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Landroid/net/wifi/SecurityParams;)V

    .line 1338
    invoke-virtual {v3}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_67

    .line 1339
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    const/4 v5, 0x2

    invoke-virtual {v3, v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionStatus(I)V

    .line 1342
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    const/16 v5, 0xd

    invoke-virtual {v3, v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionDisableReason(I)V

    .line 1345
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    const/4 v6, 0x1

    invoke-virtual {v3, v5, v6}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setDisableReasonCounter(II)V

    .line 1349
    :cond_67
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_24

    :cond_6b
    return-object v0
.end method

.method public static createPnoNetwork(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;
    .registers 4

    .line 1157
    new-instance v0, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;-><init>(Ljava/lang/String;)V

    .line 1159
    iget-boolean v1, p0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    if-eqz v1, :cond_12

    .line 1160
    iget-byte v1, v0, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->flags:B

    or-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    iput-byte v1, v0, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->flags:B

    .line 1162
    :cond_12
    iget-byte v1, v0, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->flags:B

    const/4 v2, 0x2

    or-int/2addr v1, v2

    int-to-byte v1, v1

    or-int/lit8 v1, v1, 0x4

    int-to-byte v1, v1

    .line 1163
    iput-byte v1, v0, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->flags:B

    .line 1164
    invoke-virtual {p0, v2}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 1165
    iget-byte p0, v0, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->authBitField:B

    or-int/2addr p0, v2

    int-to-byte p0, p0

    iput-byte p0, v0, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->authBitField:B

    return-object v0

    :cond_29
    const/4 v1, 0x3

    .line 1166
    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    .line 1169
    iget-byte v1, v0, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->authBitField:B

    if-eqz p0, :cond_38

    or-int/lit8 p0, v1, 0x4

    int-to-byte p0, p0

    .line 1167
    iput-byte p0, v0, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->authBitField:B

    return-object v0

    :cond_38
    or-int/lit8 p0, v1, 0x1

    int-to-byte p0, p0

    .line 1169
    iput-byte p0, v0, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->authBitField:B

    return-object v0
.end method

.method private static getBand(Landroid/net/wifi/WifiNetworkSpecifier;)I
    .registers 1

    .line 1026
    invoke-virtual {p0}, Landroid/net/wifi/WifiNetworkSpecifier;->getBand()I

    move-result p0

    return p0
.end method

.method public static getSystemTrustStorePath()Ljava/lang/String;
    .registers 1

    .line 1421
    const-string v0, "/system/etc/security/cacerts"

    return-object v0
.end method

.method public static hasCredentialChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 5

    .line 401
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_c

    return v1

    .line 405
    :cond_c
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    return v1

    .line 408
    :cond_17
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    return v1

    .line 412
    :cond_22
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    return v1

    .line 416
    :cond_2d
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38

    return v1

    .line 420
    :cond_38
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupManagementCiphers:Ljava/util/BitSet;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedGroupManagementCiphers:Ljava/util/BitSet;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    return v1

    .line 424
    :cond_43
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedSuiteBCiphers:Ljava/util/BitSet;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedSuiteBCiphers:Ljava/util/BitSet;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4e

    return v1

    .line 428
    :cond_4e
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d

    return v1

    .line 431
    :cond_5d
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_68

    return v1

    .line 434
    :cond_68
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73

    return v1

    .line 437
    :cond_73
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    if-eq v0, v2, :cond_7a

    return v1

    .line 440
    :cond_7a
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    if-eq v0, v2, :cond_81

    return v1

    .line 443
    :cond_81
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    if-eq v0, v2, :cond_88

    return v1

    .line 446
    :cond_88
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    if-eq v0, v2, :cond_8f

    return v1

    .line 449
    :cond_8f
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiConfigurationUtil;->hasEnterpriseConfigChanged(Landroid/net/wifi/WifiEnterpriseConfig;Landroid/net/wifi/WifiEnterpriseConfig;)Z

    move-result p0

    if-eqz p0, :cond_9a

    return v1

    :cond_9a
    const/4 p0, 0x0

    return p0
.end method

.method public static hasEnterpriseConfigChanged(Landroid/net/wifi/WifiEnterpriseConfig;Landroid/net/wifi/WifiEnterpriseConfig;)Z
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_d5

    if-eqz p1, :cond_d5

    .line 318
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v2

    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v3

    if-eq v2, v3, :cond_11

    return v1

    .line 321
    :cond_11
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 327
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v2

    if-nez v2, :cond_2c

    .line 328
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object p0

    .line 329
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object p1

    .line 328
    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2c

    return v1

    :cond_2c
    return v0

    .line 334
    :cond_2d
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result v2

    .line 335
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result v3

    if-eq v2, v3, :cond_38

    return v1

    .line 338
    :cond_38
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getIdentity()Ljava/lang/String;

    move-result-object v2

    .line 339
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getIdentity()Ljava/lang/String;

    move-result-object v3

    .line 338
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_47

    return v1

    .line 342
    :cond_47
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object v2

    .line 343
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object v3

    .line 342
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_56

    return v1

    .line 346
    :cond_56
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getPassword()Ljava/lang/String;

    move-result-object v2

    .line 347
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getPassword()Ljava/lang/String;

    move-result-object v3

    .line 346
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_65

    return v1

    .line 350
    :cond_65
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificates()[Ljava/security/cert/X509Certificate;

    move-result-object v2

    .line 351
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificates()[Ljava/security/cert/X509Certificate;

    move-result-object v3

    .line 352
    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_74

    return v1

    .line 355
    :cond_74
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificateAliases()[Ljava/lang/String;

    move-result-object v2

    .line 356
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getCaCertificateAliases()[Ljava/lang/String;

    move-result-object v3

    .line 355
    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_83

    return v1

    .line 359
    :cond_83
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificateAlias()Ljava/lang/String;

    move-result-object v2

    .line 360
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientCertificateAlias()Ljava/lang/String;

    move-result-object v3

    .line 359
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_92

    return v1

    .line 363
    :cond_92
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getAltSubjectMatch()Ljava/lang/String;

    move-result-object v2

    .line 364
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getAltSubjectMatch()Ljava/lang/String;

    move-result-object v3

    .line 363
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_a1

    return v1

    .line 367
    :cond_a1
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getWapiCertSuite()Ljava/lang/String;

    move-result-object v2

    .line 368
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getWapiCertSuite()Ljava/lang/String;

    move-result-object v3

    .line 367
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b0

    return v1

    .line 371
    :cond_b0
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getOcsp()I

    move-result v2

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getOcsp()I

    move-result v3

    if-eq v2, v3, :cond_bb

    return v1

    .line 374
    :cond_bb
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getDomainSuffixMatch()Ljava/lang/String;

    move-result-object v2

    .line 375
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getDomainSuffixMatch()Ljava/lang/String;

    move-result-object v3

    .line 374
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_ca

    return v1

    .line 378
    :cond_ca
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getMinimumTlsVersion()I

    move-result p1

    .line 379
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getMinimumTlsVersion()I

    move-result p0

    if-eq p1, p0, :cond_da

    return v1

    :cond_d5
    if-nez p0, :cond_db

    if-eqz p1, :cond_da

    goto :goto_db

    :cond_da
    return v0

    :cond_db
    :goto_db
    return v1
.end method

.method public static hasIpChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 5

    .line 225
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_c

    return v2

    .line 228
    :cond_c
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v0

    sget-object v1, Landroid/net/IpConfiguration$IpAssignment;->STATIC:Landroid/net/IpConfiguration$IpAssignment;

    if-ne v0, v1, :cond_22

    .line 229
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getStaticIpConfiguration()Landroid/net/StaticIpConfiguration;

    move-result-object p0

    .line 230
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getStaticIpConfiguration()Landroid/net/StaticIpConfiguration;

    move-result-object p1

    .line 229
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    xor-int/2addr p0, v2

    return p0

    :cond_22
    const/4 p0, 0x0

    return p0
.end method

.method public static hasMacRandomizationSettingsChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p0, :cond_b

    .line 284
    iget p0, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    const/4 p1, 0x3

    if-eq p0, p1, :cond_a

    return v1

    :cond_a
    return v0

    .line 286
    :cond_b
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    if-eq p1, p0, :cond_12

    return v1

    :cond_12
    return v0
.end method

.method public static hasProxyChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 5

    const/4 v0, 0x1

    if-nez p0, :cond_e

    .line 247
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object p0

    sget-object p1, Landroid/net/IpConfiguration$ProxySettings;->NONE:Landroid/net/IpConfiguration$ProxySettings;

    if-eq p0, p1, :cond_c

    return v0

    :cond_c
    const/4 p0, 0x0

    return p0

    .line 249
    :cond_e
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v1

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v2

    if-eq v1, v2, :cond_19

    return v0

    .line 252
    :cond_19
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object p0

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public static hasRepeaterEnabledChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    if-nez p0, :cond_7

    .line 268
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isRepeaterEnabled()Z

    move-result p0

    return p0

    .line 270
    :cond_7
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isRepeaterEnabled()Z

    move-result p1

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isRepeaterEnabled()Z

    move-result p0

    if-eq p1, p0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public static hasSendDhcpHostnameEnabledChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 3

    const/4 v0, 0x1

    if-nez p0, :cond_9

    .line 300
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isSendDhcpHostnameEnabled()Z

    move-result p0

    xor-int/2addr p0, v0

    return p0

    .line 302
    :cond_9
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isSendDhcpHostnameEnabled()Z

    move-result p1

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isSendDhcpHostnameEnabled()Z

    move-result p0

    if-eq p1, p0, :cond_14

    return v0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static isConfigForDppNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    const/16 v0, 0xd

    .line 183
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    return p0
.end method

.method public static isConfigForEapNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    const/4 v0, 0x3

    .line 154
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    return p0
.end method

.method public static isConfigForEnterpriseNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 1

    .line 161
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->isEnterpriseSecurityType()Z

    move-result p0

    return p0
.end method

.method public static isConfigForOpenNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    .line 208
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForWepNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-nez v0, :cond_32

    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForPskNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 209
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForWapiPskNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-nez v0, :cond_32

    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForWapiCertNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 210
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForEapNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-nez v0, :cond_32

    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForSaeNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 211
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForWpa3Enterprise192BitNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 212
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForPasspoint(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    if-nez p0, :cond_32

    const/4 p0, 0x1

    return p0

    :cond_32
    const/4 p0, 0x0

    return p0
.end method

.method public static isConfigForOweNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    const/4 v0, 0x6

    .line 143
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    return p0
.end method

.method public static isConfigForPasspoint(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    const/16 v0, 0xb

    .line 198
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v0

    if-nez v0, :cond_13

    const/16 v0, 0xc

    .line 199
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method public static isConfigForPskNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    const/4 v0, 0x2

    .line 113
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    return p0
.end method

.method public static isConfigForSaeNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    const/4 v0, 0x4

    .line 135
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    return p0
.end method

.method public static isConfigForWapiCertNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    const/16 v0, 0x8

    .line 127
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    return p0
.end method

.method public static isConfigForWapiPskNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    const/4 v0, 0x7

    .line 120
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    return p0
.end method

.method public static isConfigForWepNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    const/4 v0, 0x1

    .line 191
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    return p0
.end method

.method public static isConfigForWpa3Enterprise192BitNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    const/4 v0, 0x5

    .line 176
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    return p0
.end method

.method public static isConfigForWpa3EnterpriseNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    const/16 v0, 0x9

    .line 169
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    return p0
.end method

.method public static isConfigLinkable(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 5

    .line 1395
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    const/4 v1, 0x2

    .line 1396
    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1b

    .line 1397
    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object v1

    .line 1398
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_1b

    return v3

    .line 1403
    :cond_1b
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeUpgradeOffloadEnabled()Z

    move-result v0

    if-eqz v0, :cond_33

    const/4 v0, 0x4

    .line 1404
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_33

    .line 1405
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object p0

    .line 1406
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_33

    return v3

    :cond_33
    const/4 p0, 0x0

    return p0
.end method

.method public static isMatchAllNetworkSpecifier(Landroid/net/wifi/WifiNetworkSpecifier;)Z
    .registers 3

    .line 1014
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    .line 1015
    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    .line 1016
    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/os/PatternMatcher;->match(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object v0, Lcom/android/server/wifi/WifiConfigurationUtil;->MATCH_ALL_BSSID_PATTERN:Landroid/util/Pair;

    .line 1017
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private static isMatchNoneNetworkSpecifier(Landroid/net/wifi/WifiNetworkSpecifier;)Z
    .registers 4

    .line 996
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    .line 997
    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    .line 998
    invoke-virtual {v0}, Landroid/os/PatternMatcher;->getType()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_18

    .line 999
    invoke-virtual {v0}, Landroid/os/PatternMatcher;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    return v2

    .line 1002
    :cond_18
    sget-object v0, Lcom/android/server/wifi/WifiConfigurationUtil;->MATCH_NONE_BSSID_PATTERN:Landroid/util/Pair;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    return v2

    :cond_21
    const/4 p0, 0x0

    return p0
.end method

.method public static isSameNetwork(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 6

    const/4 v0, 0x1

    if-nez p0, :cond_6

    if-nez p1, :cond_6

    return v0

    :cond_6
    const/4 v1, 0x0

    if-eqz p0, :cond_48

    if-nez p1, :cond_c

    goto :goto_48

    .line 1130
    :cond_c
    iget v2, p0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v3, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq v2, v3, :cond_13

    return v1

    .line 1133
    :cond_13
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 1136
    :cond_1e
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v2

    .line 1137
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v3

    .line 1136
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    return v1

    .line 1140
    :cond_35
    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiConfigurationUtil;->hasCredentialChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_3c

    return v1

    .line 1143
    :cond_3c
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isWifi7Enabled()Z

    move-result p0

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isWifi7Enabled()Z

    move-result p1

    if-eq p0, p1, :cond_47

    return v1

    :cond_47
    return v0

    :cond_48
    :goto_48
    return v1
.end method

.method private static isSecurityParamsSupported(Landroid/net/wifi/SecurityParams;)Z
    .registers 3

    .line 1243
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    .line 1244
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    .line 1245
    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object v0

    .line 1246
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result p0

    const/4 v1, 0x4

    if-eq p0, v1, :cond_23

    const/4 v1, 0x6

    if-eq p0, v1, :cond_1c

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/16 p0, 0x1d

    .line 1250
    invoke-virtual {v0, p0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0

    :cond_23
    const/16 p0, 0x1b

    .line 1248
    invoke-virtual {v0, p0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0
.end method

.method public static isSecurityParamsValid(Landroid/net/wifi/SecurityParams;)Z
    .registers 3

    .line 1261
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 1262
    :cond_8
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isSecurityParamsSupported(Landroid/net/wifi/SecurityParams;)Z

    move-result p0

    if-nez p0, :cond_f

    return v1

    :cond_f
    const/4 p0, 0x1

    return p0
.end method

.method private static isValidNetworkSpecifier(Landroid/net/wifi/WifiNetworkSpecifier;)Z
    .registers 3

    .line 983
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    .line 984
    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    if-nez p0, :cond_a

    goto :goto_1b

    .line 988
    :cond_a
    invoke-virtual {v0}, Landroid/os/PatternMatcher;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v0, :cond_1b

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-nez p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x1

    return p0

    :cond_1b
    :goto_1b
    return v1
.end method

.method private static shouldOmitAutoUpgradeParams(Landroid/net/wifi/SecurityParams;)Z
    .registers 4

    .line 1229
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 1231
    :cond_8
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    const/4 v2, 0x4

    .line 1233
    invoke-virtual {p0, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 1234
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeUpgradeEnabled()Z

    move-result p0

    :goto_1b
    xor-int/lit8 p0, p0, 0x1

    return p0

    :cond_1e
    const/4 v2, 0x6

    .line 1236
    invoke-virtual {p0, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result p0

    if-eqz p0, :cond_2a

    .line 1237
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isOweUpgradeEnabled()Z

    move-result p0

    goto :goto_1b

    :cond_2a
    return v1
.end method

.method public static validate(Landroid/net/wifi/WifiConfiguration;JZ)Z
    .registers 4

    .line 884
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/GeneralUtil;->longToBitset(J)Ljava/util/BitSet;

    move-result-object p1

    invoke-static {p0, p1, p3}, Lcom/android/server/wifi/WifiConfigurationUtil;->validate(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Z)Z

    move-result p0

    return p0
.end method

.method public static validate(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Z)Z
    .registers 8

    .line 807
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v0, p2}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateSsid(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 810
    :cond_a
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBssid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_fa

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->dhcpServer:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBssid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_fa

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    .line 811
    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBssid(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_24

    goto/16 :goto_fa

    .line 814
    :cond_24
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBitSets(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-nez v0, :cond_2b

    return v1

    .line 817
    :cond_2b
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateKeyMgmt(Ljava/util/BitSet;)Z

    move-result v0

    if-nez v0, :cond_34

    return v1

    .line 820
    :cond_34
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateSecurityParameters(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_3f

    return v1

    .line 823
    :cond_3f
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validatePasspoint(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-nez v0, :cond_46

    return v1

    .line 826
    :cond_46
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;)Z

    move-result v0

    if-nez v0, :cond_51

    return v1

    :cond_51
    const/4 v0, 0x1

    .line 830
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v2

    .line 835
    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    if-eqz v2, :cond_65

    if-eqz v3, :cond_6e

    .line 831
    iget v2, p0, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    .line 832
    invoke-static {v3, v2, p2}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateWepKeys([Ljava/lang/String;IZ)Z

    move-result v2

    if-nez v2, :cond_6e

    return v1

    .line 835
    :cond_65
    iget v2, p0, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    invoke-static {v3, v2, v1}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateWepKeys([Ljava/lang/String;IZ)Z

    move-result v2

    if-nez v2, :cond_6e

    return v1

    :cond_6e
    const/4 v2, 0x2

    .line 838
    invoke-virtual {p0, v2}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v3

    if-eqz v3, :cond_7e

    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 839
    invoke-static {v3, p2, v1, v1}, Lcom/android/server/wifi/WifiConfigurationUtil;->validatePassword(Ljava/lang/String;ZZZ)Z

    move-result v3

    if-nez v3, :cond_7e

    return v1

    :cond_7e
    const/4 v3, 0x4

    .line 842
    invoke-virtual {p0, v3}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v3

    if-eqz v3, :cond_8e

    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 843
    invoke-static {v3, p2, v0, v1}, Lcom/android/server/wifi/WifiConfigurationUtil;->validatePassword(Ljava/lang/String;ZZZ)Z

    move-result v3

    if-nez v3, :cond_8e

    return v1

    :cond_8e
    const/4 v3, 0x7

    .line 846
    invoke-virtual {p0, v3}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v3

    if-eqz v3, :cond_9e

    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 847
    invoke-static {v3, p2, v1, v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validatePassword(Ljava/lang/String;ZZZ)Z

    move-result v3

    if-nez v3, :cond_9e

    return v1

    :cond_9e
    const/16 v3, 0xd

    .line 850
    invoke-virtual {p0, v3}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v3

    const-string v4, "WifiConfigurationUtil"

    if-eqz v3, :cond_b6

    const/16 v3, 0x36

    .line 851
    invoke-virtual {p1, v3}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    if-nez p1, :cond_b6

    .line 852
    const-string p0, "DPP AKM is not supported"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 855
    :cond_b6
    invoke-static {p0, p2}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateEnterpriseConfig(Landroid/net/wifi/WifiConfiguration;Z)Z

    move-result p1

    if-nez p1, :cond_bd

    return v1

    .line 860
    :cond_bd
    iget-object p1, p0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    if-eqz p1, :cond_cf

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->needsPreSharedKey()Z

    move-result p1

    if-nez p1, :cond_cf

    .line 861
    const-string p1, "preSharedKey set with an invalid KeyMgmt, resetting KeyMgmt to WPA_PSK"

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 862
    invoke-virtual {p0, v2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 864
    :cond_cf
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getIpConfiguration()Landroid/net/IpConfiguration;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateIpConfiguration(Landroid/net/IpConfiguration;)Z

    move-result p1

    if-nez p1, :cond_da

    return v1

    .line 868
    :cond_da
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getDppConnector()[B

    move-result-object p1

    array-length p1, p1

    const/16 p2, 0x800

    if-gt p1, p2, :cond_fa

    .line 869
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getDppCSignKey()[B

    move-result-object p1

    array-length p1, p1

    if-gt p1, p2, :cond_fa

    .line 870
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getDppPrivateEcKey()[B

    move-result-object p1

    array-length p1, p1

    if-gt p1, p2, :cond_fa

    .line 871
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getDppNetAccessKey()[B

    move-result-object p0

    array-length p0, p0

    if-le p0, p2, :cond_f9

    goto :goto_fa

    :cond_f9
    return v0

    :cond_fa
    :goto_fa
    return v1
.end method

.method private static validateBitSet(Ljava/util/BitSet;I)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 647
    :cond_4
    invoke-virtual {p0}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/BitSet;

    .line 648
    invoke-virtual {p0, v0, p1}, Ljava/util/BitSet;->clear(II)V

    .line 649
    invoke-virtual {p0}, Ljava/util/BitSet;->isEmpty()Z

    move-result p0

    return p0
.end method

.method private static validateBitSets(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 5

    .line 654
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    sget-object v1, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    array-length v1, v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBitSet(Ljava/util/BitSet;I)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "WifiConfigurationUtil"

    if-nez v0, :cond_22

    .line 656
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "validateBitsets failed: invalid allowedKeyManagement bitset "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 661
    :cond_22
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    sget-object v3, Landroid/net/wifi/WifiConfiguration$Protocol;->strings:[Ljava/lang/String;

    array-length v3, v3

    invoke-static {v0, v3}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBitSet(Ljava/util/BitSet;I)Z

    move-result v0

    if-nez v0, :cond_41

    .line 663
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "validateBitsets failed: invalid allowedProtocols bitset "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 668
    :cond_41
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    sget-object v3, Landroid/net/wifi/WifiConfiguration$AuthAlgorithm;->strings:[Ljava/lang/String;

    array-length v3, v3

    invoke-static {v0, v3}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBitSet(Ljava/util/BitSet;I)Z

    move-result v0

    if-nez v0, :cond_60

    .line 670
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "validateBitsets failed: invalid allowedAuthAlgorithms bitset "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 675
    :cond_60
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    sget-object v3, Landroid/net/wifi/WifiConfiguration$GroupCipher;->strings:[Ljava/lang/String;

    array-length v3, v3

    invoke-static {v0, v3}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBitSet(Ljava/util/BitSet;I)Z

    move-result v0

    if-nez v0, :cond_7f

    .line 677
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "validateBitsets failed: invalid allowedGroupCiphers bitset "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 682
    :cond_7f
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    sget-object v3, Landroid/net/wifi/WifiConfiguration$PairwiseCipher;->strings:[Ljava/lang/String;

    array-length v3, v3

    invoke-static {v0, v3}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBitSet(Ljava/util/BitSet;I)Z

    move-result v0

    if-nez v0, :cond_9e

    .line 684
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "validateBitsets failed: invalid allowedPairwiseCiphers bitset "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_9e
    const/4 p0, 0x1

    return p0
.end method

.method private static validateBssid(Landroid/net/MacAddress;)Z
    .registers 2

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 500
    :cond_4
    invoke-virtual {p0}, Landroid/net/MacAddress;->getAddressType()I

    move-result p0

    if-eq p0, v0, :cond_13

    .line 501
    const-string p0, "WifiConfigurationUtil"

    const-string v0, "validateBssid failed: invalid bssid"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_13
    return v0
.end method

.method private static validateBssid(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 509
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, "WifiConfigurationUtil"

    const/4 v3, 0x0

    if-eqz v1, :cond_13

    .line 510
    const-string p0, "validateBssid failed: empty string"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 514
    :cond_13
    const-string v1, "any"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    return v0

    .line 517
    :cond_1c
    :try_start_1c
    invoke-static {p0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p0
    :try_end_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1c .. :try_end_20} :catch_28

    .line 522
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBssid(Landroid/net/MacAddress;)Z

    move-result p0

    if-nez p0, :cond_27

    return v3

    :cond_27
    return v0

    .line 519
    :catch_28
    const-string v0, "validateBssid failed: malformed string: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3
.end method

.method private static validateBssidPattern(Landroid/util/Pair;)Z
    .registers 6

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 965
    :cond_4
    iget-object v1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Landroid/net/MacAddress;

    .line 966
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Landroid/net/MacAddress;

    .line 967
    invoke-virtual {v1}, Landroid/net/MacAddress;->getAddressType()I

    move-result v2

    const/4 v3, 0x0

    const-string v4, "WifiConfigurationUtil"

    if-eq v2, v0, :cond_27

    .line 968
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "validateBssidPatternMatcher failed : invalid base address: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 971
    :cond_27
    sget-object v2, Landroid/net/wifi/WifiManager;->ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_51

    sget-object v2, Landroid/net/wifi/WifiManager;->ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

    .line 972
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_51

    .line 973
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "validateBssidPatternMatcher failed : invalid mask/base: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_51
    return v0
.end method

.method private static validateEnterpriseConfig(Landroid/net/wifi/WifiConfiguration;Z)Z
    .registers 7

    const/4 v0, 0x3

    .line 1356
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    const/16 v1, 0x9

    .line 1357
    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 1358
    :cond_10
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    const/4 v1, 0x5

    .line 1361
    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_2e

    .line 1362
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v1

    if-eqz v1, :cond_2d

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1363
    invoke-virtual {v1}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v1

    if-eq v1, v3, :cond_2e

    :cond_2d
    return v2

    .line 1366
    :cond_2e
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v1

    if-eqz v1, :cond_76

    .line 1367
    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v1}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v1

    const/4 v4, 0x2

    if-eqz v1, :cond_45

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1368
    invoke-virtual {v1}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v1

    if-ne v1, v4, :cond_76

    .line 1370
    :cond_45
    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v1}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result v1

    if-eq v1, v4, :cond_54

    if-eq v1, v0, :cond_54

    if-eq v1, v3, :cond_54

    const/4 v0, 0x4

    if-ne v1, v0, :cond_76

    :cond_54
    if-eqz p1, :cond_62

    .line 1377
    iget-object p1, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getPassword()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6e

    :cond_62
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1378
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getIdentity()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_76

    .line 1379
    :cond_6e
    const-string p0, "WifiConfigurationUtil"

    const-string p1, "Enterprise network without an identity or a password set"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_76
    return v3
.end method

.method private static validateIpConfiguration(Landroid/net/IpConfiguration;)Z
    .registers 8

    .line 723
    const-string v0, "WifiConfigurationUtil"

    const/4 v1, 0x0

    if-nez p0, :cond_b

    .line 724
    const-string p0, "validateIpConfiguration failed: null IpConfiguration"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 727
    :cond_b
    invoke-virtual {p0}, Landroid/net/IpConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v2

    sget-object v3, Landroid/net/IpConfiguration$IpAssignment;->STATIC:Landroid/net/IpConfiguration$IpAssignment;

    const/16 v4, 0x64

    const/16 v5, 0x200

    if-ne v2, v3, :cond_5b

    .line 728
    invoke-virtual {p0}, Landroid/net/IpConfiguration;->getStaticIpConfiguration()Landroid/net/StaticIpConfiguration;

    move-result-object v2

    if-nez v2, :cond_23

    .line 730
    const-string p0, "validateIpConfiguration failed: null StaticIpConfiguration"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 733
    :cond_23
    invoke-virtual {v2}, Landroid/net/StaticIpConfiguration;->getIpAddress()Landroid/net/LinkAddress;

    move-result-object v3

    if-nez v3, :cond_2f

    .line 734
    const-string p0, "validateIpConfiguration failed: null static ip Address"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 737
    :cond_2f
    invoke-virtual {v2}, Landroid/net/StaticIpConfiguration;->getDnsServers()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_45

    .line 738
    invoke-virtual {v2}, Landroid/net/StaticIpConfiguration;->getDnsServers()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v4, :cond_45

    .line 739
    const-string p0, "validateIpConfiguration failed: too many DNS server"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 742
    :cond_45
    invoke-virtual {v2}, Landroid/net/StaticIpConfiguration;->getDomains()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5b

    .line 743
    invoke-virtual {v2}, Landroid/net/StaticIpConfiguration;->getDomains()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v5, :cond_5b

    .line 744
    const-string p0, "validateIpConfiguration failed: domain name too long"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 748
    :cond_5b
    invoke-virtual {p0}, Landroid/net/IpConfiguration;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object p0

    if-eqz p0, :cond_b1

    .line 750
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->isValid()Z

    move-result v2

    if-nez v2, :cond_6d

    .line 751
    const-string p0, "validateIpConfiguration failed: invalid proxy info"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 754
    :cond_6d
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_83

    .line 755
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v5, :cond_83

    .line 756
    const-string p0, "validateIpConfiguration failed: host name too long"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 759
    :cond_83
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getExclusionList()[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_b1

    .line 760
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getExclusionList()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-le v2, v4, :cond_96

    .line 761
    const-string p0, "validateIpConfiguration failed: too many entry in exclusion list"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 765
    :cond_96
    invoke-virtual {p0}, Landroid/net/ProxyInfo;->getExclusionList()[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    move v3, v1

    move v4, v3

    :goto_9d
    if-ge v3, v2, :cond_b1

    aget-object v6, p0, v3

    .line 766
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v4, v6

    if-le v4, v5, :cond_ae

    .line 768
    const-string p0, "validateIpConfiguration failed: exclusion list size too large"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_ae
    add-int/lit8 v3, v3, 0x1

    goto :goto_9d

    :cond_b1
    const/4 p0, 0x1

    return p0
.end method

.method private static validateKeyMgmt(Ljava/util/BitSet;)Z
    .registers 7

    .line 692
    invoke-virtual {p0}, Ljava/util/BitSet;->cardinality()I

    move-result v0

    const/4 v1, 0x0

    const-string v2, "WifiConfigurationUtil"

    const/4 v3, 0x1

    if-le v0, v3, :cond_50

    .line 693
    invoke-virtual {p0}, Ljava/util/BitSet;->cardinality()I

    move-result v0

    const/4 v4, 0x3

    if-le v0, v4, :cond_17

    .line 694
    const-string p0, "validateKeyMgmt failed: cardinality > 3"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_17
    const/4 v0, 0x2

    .line 697
    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-nez v5, :cond_24

    .line 698
    const-string p0, "validateKeyMgmt failed: not WPA_EAP"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 701
    :cond_24
    invoke-virtual {p0, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-nez v5, :cond_30

    .line 702
    const-string p0, "validateKeyMgmt failed: not 8021X"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 706
    :cond_30
    invoke-virtual {p0}, Ljava/util/BitSet;->cardinality()I

    move-result v5

    if-ne v5, v4, :cond_50

    .line 707
    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 708
    invoke-virtual {p0, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_4a

    const/16 v0, 0xa

    .line 709
    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_50

    .line 710
    :cond_4a
    const-string p0, "validateKeyMgmt failed: not SUITE_B_192"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 715
    :cond_50
    invoke-virtual {p0}, Ljava/util/BitSet;->cardinality()I

    move-result p0

    if-nez p0, :cond_5c

    .line 716
    const-string p0, "validateKeyMgmt failed: cardinality = 0"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_5c
    return v3
.end method

.method private static validateNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 925
    :cond_4
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoice()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x200

    invoke-static {v1, v2}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateStringField(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 926
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBssid(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p0, 0x1

    return p0

    :cond_1c
    return v0
.end method

.method public static validateNetworkSpecifier(Landroid/net/wifi/WifiNetworkSpecifier;I)Z
    .registers 6

    .line 1053
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isValidNetworkSpecifier(Landroid/net/wifi/WifiNetworkSpecifier;)Z

    move-result v0

    const-string v1, "WifiConfigurationUtil"

    const/4 v2, 0x0

    if-nez v0, :cond_f

    .line 1054
    const-string p0, "validateNetworkSpecifier failed : invalid network specifier"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1057
    :cond_f
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isMatchNoneNetworkSpecifier(Landroid/net/wifi/WifiNetworkSpecifier;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1058
    const-string p0, "validateNetworkSpecifier failed : match-none specifier"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1061
    :cond_1b
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isMatchAllNetworkSpecifier(Landroid/net/wifi/WifiNetworkSpecifier;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1062
    const-string p0, "validateNetworkSpecifier failed : match-all specifier"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1065
    :cond_27
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->getBand(Landroid/net/wifi/WifiNetworkSpecifier;)I

    move-result v0

    invoke-static {v0}, Landroid/net/wifi/WifiNetworkSpecifier;->validateBand(I)Z

    move-result v0

    if-nez v0, :cond_32

    return v2

    .line 1068
    :cond_32
    invoke-virtual {p0}, Landroid/net/wifi/WifiNetworkSpecifier;->getPreferredChannelFrequenciesMhz()[I

    move-result-object v0

    array-length v0, v0

    if-le v0, p1, :cond_3a

    return v2

    .line 1071
    :cond_3a
    iget-object p1, p0, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 1072
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    invoke-virtual {v0}, Landroid/os/PatternMatcher;->getType()I

    move-result v0

    const/4 v3, 0x1

    if-nez v0, :cond_56

    .line 1075
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    invoke-virtual {v0}, Landroid/os/PatternMatcher;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/util/NativeUtil;->addEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateSsid(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_60

    return v2

    .line 1079
    :cond_56
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    if-eqz v0, :cond_60

    .line 1080
    const-string p0, "validateNetworkSpecifier failed : ssid pattern not supported for hidden networks"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1085
    :cond_60
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    sget-object v1, Landroid/net/MacAddress;->BROADCAST_ADDRESS:Landroid/net/MacAddress;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_79

    .line 1087
    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Landroid/net/MacAddress;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBssid(Landroid/net/MacAddress;)Z

    move-result p0

    if-nez p0, :cond_82

    return v2

    .line 1091
    :cond_79
    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBssidPattern(Landroid/util/Pair;)Z

    move-result p0

    if-nez p0, :cond_82

    return v2

    .line 1095
    :cond_82
    invoke-static {p1}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateBitSets(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    if-nez p0, :cond_89

    return v2

    .line 1098
    :cond_89
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateKeyMgmt(Ljava/util/BitSet;)Z

    move-result p0

    if-nez p0, :cond_92

    return v2

    :cond_92
    const/4 p0, 0x2

    .line 1101
    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    if-eqz p0, :cond_a2

    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 1102
    invoke-static {p0, v3, v2, v2}, Lcom/android/server/wifi/WifiConfigurationUtil;->validatePassword(Ljava/lang/String;ZZZ)Z

    move-result p0

    if-nez p0, :cond_a2

    return v2

    :cond_a2
    const/4 p0, 0x4

    .line 1105
    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    if-eqz p0, :cond_b2

    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 1106
    invoke-static {p0, v3, v3, v2}, Lcom/android/server/wifi/WifiConfigurationUtil;->validatePassword(Ljava/lang/String;ZZZ)Z

    move-result p0

    if-nez p0, :cond_b2

    return v2

    :cond_b2
    return v3
.end method

.method private static validatePasspoint(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 4

    .line 892
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    const/16 v1, 0xff

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateStringField(Ljava/lang/String;I)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_c

    return v2

    .line 895
    :cond_c
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateStringField(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_15

    return v2

    .line 899
    :cond_15
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateRoamingConsortiumIds([J)Z

    move-result v0

    if-nez v0, :cond_1e

    return v2

    .line 902
    :cond_1e
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateUpdateIdentifier(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_27

    return v2

    :cond_27
    const/4 p0, 0x1

    return p0
.end method

.method public static validatePassword(Ljava/lang/String;ZZZ)Z
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 533
    const-string v2, "WifiConfigurationUtil"

    if-eqz p1, :cond_e

    if-nez p0, :cond_1a

    .line 535
    const-string p0, "validatePassword: null string"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_e
    if-nez p0, :cond_11

    return v0

    .line 542
    :cond_11
    const-string p1, "*"

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    return v0

    .line 548
    :cond_1a
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_26

    .line 549
    const-string p0, "validatePassword failed: empty string"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 552
    :cond_26
    const-string p1, "\""

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_68

    .line 554
    sget-object p1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    if-eqz p2, :cond_38

    const/4 p2, 0x3

    goto :goto_3a

    :cond_38
    const/16 p2, 0xa

    .line 562
    :goto_3a
    array-length p3, p1

    if-ge p3, p2, :cond_50

    .line 563
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "validatePassword failed: ASCII string size too small: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 567
    :cond_50
    array-length p2, p1

    const/16 p3, 0x41

    if-le p2, p3, :cond_a6

    .line 568
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "validatePassword failed: ASCII string size too large: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_68
    if-eqz p3, :cond_88

    .line 576
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p2, 0x64

    if-le p1, p2, :cond_a6

    .line 577
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "validatePassword failed: WAPI hex string too long: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 578
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 577
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 581
    :cond_88
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p2, 0x40

    if-eq p1, p2, :cond_a6

    .line 582
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "validatePassword failed: hex string size mismatch: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 583
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 582
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 588
    :cond_a6
    :try_start_a6
    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->hexOrQuotedStringToBytes(Ljava/lang/String;)Ljava/util/ArrayList;
    :try_end_a9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a6 .. :try_end_a9} :catch_aa

    return v0

    .line 590
    :catch_aa
    const-string p1, "validatePassword failed: malformed string: "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private static validateRoamingConsortiumIds([J)Z
    .registers 9

    if-eqz p0, :cond_2f

    .line 931
    array-length v0, p0

    const/16 v1, 0x24

    const-string v2, "WifiConfigurationUtil"

    const/4 v3, 0x0

    if-le v0, v1, :cond_10

    .line 932
    const-string p0, "too many Roaming Consortium Organization Identifiers in the profile"

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 936
    :cond_10
    array-length v0, p0

    move v1, v3

    :goto_12
    if-ge v1, v0, :cond_2f

    aget-wide v4, p0, v1

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-ltz v6, :cond_29

    const-wide v6, 0xffffffffffL

    cmp-long v4, v4, v6

    if-lez v4, :cond_26

    goto :goto_29

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 938
    :cond_29
    :goto_29
    const-string p0, "Organization Identifiers is out of range"

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_2f
    const/4 p0, 0x1

    return p0
.end method

.method private static validateSecurityParameters(Ljava/util/List;)Z
    .registers 5

    .line 947
    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    .line 948
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 949
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_36

    const/16 v3, 0xd

    if-le v1, v3, :cond_23

    goto :goto_36

    .line 953
    :cond_23
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    return v2

    .line 956
    :cond_2e
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_36
    :goto_36
    return v2

    :cond_37
    const/4 p0, 0x1

    return p0
.end method

.method private static validateSsid(Ljava/lang/String;Z)Z
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 457
    const-string v2, "WifiConfigurationUtil"

    if-eqz p1, :cond_e

    if-nez p0, :cond_11

    .line 459
    const-string p0, "validateSsid : null string"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_e
    if-nez p0, :cond_11

    return v0

    .line 468
    :cond_11
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1d

    .line 469
    const-string p0, "validateSsid failed: empty string"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 472
    :cond_1d
    const-string p1, "\""

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_44

    .line 473
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v3, 0x22

    if-le p1, v3, :cond_63

    .line 474
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "validateSsid failed: plaintext ssid "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " longer than 32 chars"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 478
    :cond_44
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v3, 0x40

    if-le p1, v3, :cond_63

    .line 479
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "validateSsid failed: hex ssid "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " longer than 32 bytes"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 485
    :cond_63
    :try_start_63
    invoke-static {p0}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object p0
    :try_end_67
    .catch Ljava/lang/IllegalArgumentException; {:try_start_63 .. :try_end_67} :catch_75

    .line 490
    invoke-virtual {p0}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object p0

    array-length p0, p0

    if-nez p0, :cond_74

    .line 492
    const-string p0, "validateSsid failed: ssid 0 length!"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_74
    return v0

    .line 487
    :catch_75
    const-string p1, "validateSsid failed: malformed string: "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private static validateStringField(Ljava/lang/String;I)Z
    .registers 2

    if-eqz p0, :cond_b

    .line 888
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-gt p0, p1, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method private static validateUpdateIdentifier(Ljava/lang/String;)Z
    .registers 3

    .line 909
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 913
    :cond_8
    :try_start_8
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_b} :catch_c

    return v1

    :catch_c
    const/4 p0, 0x0

    return p0
.end method

.method private static validateWepKeys([Ljava/lang/String;IZ)Z
    .registers 9

    .line 597
    const-string v0, "WifiConfigurationUtil"

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p2, :cond_e

    if-nez p0, :cond_29

    .line 599
    const-string p0, "validateWepKeys: null string"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_e
    if-nez p0, :cond_11

    return v1

    :cond_11
    move v3, v1

    move p2, v2

    .line 608
    :goto_13
    array-length v4, p0

    if-ge p2, v4, :cond_26

    .line 609
    aget-object v4, p0, p2

    if-eqz v4, :cond_23

    const-string v5, "*"

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_23

    move v3, v2

    :cond_23
    add-int/lit8 p2, p2, 0x1

    goto :goto_13

    :cond_26
    if-eqz v3, :cond_29

    return v1

    :cond_29
    move p2, v2

    .line 620
    :goto_2a
    array-length v3, p0

    if-ge p2, v3, :cond_7d

    .line 621
    aget-object v3, p0, p2

    if-eqz v3, :cond_7a

    .line 624
    :try_start_31
    invoke-static {v3}, Lcom/android/server/wifi/util/NativeUtil;->hexOrQuotedStringToBytes(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    .line 625
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x5

    if-eq v4, v5, :cond_7a

    .line 626
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/16 v4, 0xd

    if-eq v3, v4, :cond_7a

    .line 627
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "validateWepKeys: invalid wep key length "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p0, p0, p2

    .line 628
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " at index "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 627
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_66
    .catch Ljava/lang/IllegalArgumentException; {:try_start_31 .. :try_end_66} :catch_67

    return v2

    :catch_67
    move-exception p0

    .line 632
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "validateWepKeys: invalid wep key at index "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2

    :cond_7a
    add-int/lit8 p2, p2, 0x1

    goto :goto_2a

    .line 637
    :cond_7d
    array-length p2, p0

    if-lt p1, p2, :cond_9b

    .line 638
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "validateWepKeys: invalid wep tx key index "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " wepKeys len: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p0, p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_9b
    return v1
.end method
