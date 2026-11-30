.class Lcom/android/server/wifi/WifiBackupDataV1Parser;
.super Ljava/lang/Object;
.source "WifiBackupDataV1Parser.java"

# interfaces
.implements Lcom/android/server/wifi/WifiBackupDataParser;


# static fields
.field private static final HIGHEST_SUPPORTED_MINOR_VERSION:I

.field private static final IP_CONFIGURATION_LAST_MINOR_SUPPORTED_TAGS:Ljava/util/Set;

.field private static final WIFI_CONFIGURATION_MINOR_V0_SUPPORTED_TAGS:Ljava/util/Set;

.field private static final WIFI_CONFIGURATION_MINOR_V1_SUPPORTED_TAGS:Ljava/util/Set;

.field private static final WIFI_CONFIGURATION_MINOR_V2_SUPPORTED_TAGS:Ljava/util/Set;

.field private static final WIFI_CONFIGURATION_MINOR_V3_SUPPORTED_TAGS:Ljava/util/Set;

.field private static final WIFI_CONFIGURATION_MINOR_V4_SUPPORTED_TAGS:Ljava/util/Set;

.field private static final WIFI_CONFIGURATION_MINOR_V5_SUPPORTED_TAGS:Ljava/util/Set;


# direct methods
.method static constructor <clinit>()V
    .registers 14

    .line 100
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x5

    goto :goto_9

    :cond_8
    const/4 v0, 0x4

    :goto_9
    sput v0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->HIGHEST_SUPPORTED_MINOR_VERSION:I

    .line 103
    const-string v12, "AllowedPairwiseCiphers"

    const-string v13, "Shared"

    const-string v1, "ConfigKey"

    const-string v2, "SSID"

    const-string v3, "PreSharedKey"

    const-string v4, "WEPKeys"

    const-string v5, "WEPTxKeyIndex"

    const-string v6, "HiddenSSID"

    const-string v7, "RequirePMF"

    const-string v8, "AllowedKeyMgmt"

    const-string v9, "AllowedProtocols"

    const-string v10, "AllowedAuthAlgos"

    const-string v11, "AllowedGroupCiphers"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Set;->of([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->WIFI_CONFIGURATION_MINOR_V0_SUPPORTED_TAGS:Ljava/util/Set;

    .line 119
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lcom/android/server/wifi/WifiBackupDataV1Parser;->WIFI_CONFIGURATION_MINOR_V1_SUPPORTED_TAGS:Ljava/util/Set;

    .line 122
    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 124
    const-string v0, "MeteredOverride"

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 129
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->WIFI_CONFIGURATION_MINOR_V2_SUPPORTED_TAGS:Ljava/util/Set;

    .line 132
    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 134
    const-string v1, "AutoJoinEnabled"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 139
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lcom/android/server/wifi/WifiBackupDataV1Parser;->WIFI_CONFIGURATION_MINOR_V3_SUPPORTED_TAGS:Ljava/util/Set;

    .line 142
    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 144
    const-string v0, "SecurityParamsList"

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 146
    const-string v0, "SecurityParams"

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 148
    const-string v0, "SecurityType"

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 150
    const-string v0, "SaeIsH2eOnlyMode"

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 152
    const-string v0, "SaeIsPkOnlyMode"

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 154
    const-string v0, "IsAddedByAutoUpgrade"

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 156
    const-string v0, "DeletionPriority"

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 158
    const-string v0, "NumRebootsSinceLastUse"

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 163
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->WIFI_CONFIGURATION_MINOR_V4_SUPPORTED_TAGS:Ljava/util/Set;

    .line 166
    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 168
    const-string v1, "EnableWifi7"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 170
    const-string v1, "RepeaterEnabled"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 172
    const-string v1, "SendDhcpHostname"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 177
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lcom/android/server/wifi/WifiBackupDataV1Parser;->WIFI_CONFIGURATION_MINOR_V5_SUPPORTED_TAGS:Ljava/util/Set;

    .line 180
    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 182
    const-string v0, "AllowedToUpdateByOtherUsers"

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 188
    const-string v10, "ProxyExclusionList"

    const-string v11, "ProxyPac"

    const-string v2, "IpAssignment"

    const-string v3, "LinkAddress"

    const-string v4, "LinkPrefixLength"

    const-string v5, "GatewayAddress"

    const-string v6, "DNSServers"

    const-string v7, "ProxySettings"

    const-string v8, "ProxyHost"

    const-string v9, "ProxyPort"

    invoke-static/range {v2 .. v11}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->IP_CONFIGURATION_LAST_MINOR_SUPPORTED_TAGS:Ljava/util/Set;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clearAnyKnownIssuesInParsedConfiguration(Landroid/net/wifi/WifiConfiguration;)V
    .registers 4

    .line 293
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->length()I

    move-result v0

    sget-object v1, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    array-length v2, v1

    if-le v0, v2, :cond_15

    .line 295
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    array-length v1, v1

    .line 297
    invoke-virtual {v0}, Ljava/util/BitSet;->length()I

    move-result v2

    .line 295
    invoke-virtual {v0, v1, v2}, Ljava/util/BitSet;->clear(II)V

    .line 300
    :cond_15
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->length()I

    move-result v0

    sget-object v1, Landroid/net/wifi/WifiConfiguration$Protocol;->strings:[Ljava/lang/String;

    array-length v2, v1

    if-le v0, v2, :cond_2a

    .line 302
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    array-length v1, v1

    .line 304
    invoke-virtual {v0}, Ljava/util/BitSet;->length()I

    move-result v2

    .line 302
    invoke-virtual {v0, v1, v2}, Ljava/util/BitSet;->clear(II)V

    .line 307
    :cond_2a
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->length()I

    move-result v0

    sget-object v1, Landroid/net/wifi/WifiConfiguration$AuthAlgorithm;->strings:[Ljava/lang/String;

    array-length v2, v1

    if-le v0, v2, :cond_3f

    .line 309
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    array-length v1, v1

    .line 311
    invoke-virtual {v0}, Ljava/util/BitSet;->length()I

    move-result v2

    .line 309
    invoke-virtual {v0, v1, v2}, Ljava/util/BitSet;->clear(II)V

    .line 314
    :cond_3f
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->length()I

    move-result v0

    sget-object v1, Landroid/net/wifi/WifiConfiguration$GroupCipher;->strings:[Ljava/lang/String;

    array-length v2, v1

    if-le v0, v2, :cond_54

    .line 316
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    array-length v1, v1

    .line 318
    invoke-virtual {v0}, Ljava/util/BitSet;->length()I

    move-result v2

    .line 316
    invoke-virtual {v0, v1, v2}, Ljava/util/BitSet;->clear(II)V

    .line 321
    :cond_54
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->length()I

    move-result v0

    sget-object v1, Landroid/net/wifi/WifiConfiguration$PairwiseCipher;->strings:[Ljava/lang/String;

    array-length v2, v1

    if-le v0, v2, :cond_69

    .line 323
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    array-length v0, v1

    .line 325
    invoke-virtual {p0}, Ljava/util/BitSet;->length()I

    move-result v1

    .line 323
    invoke-virtual {p0, v0, v1}, Ljava/util/BitSet;->clear(II)V

    :cond_69
    return-void
.end method

.method private static getSupportedIpConfigurationTags(I)Ljava/util/Set;
    .registers 3

    if-eqz p0, :cond_27

    const/4 v0, 0x1

    if-eq p0, v0, :cond_27

    const/4 v0, 0x2

    if-eq p0, v0, :cond_27

    const/4 v0, 0x3

    if-eq p0, v0, :cond_27

    const/4 v0, 0x4

    if-eq p0, v0, :cond_27

    const/4 v0, 0x5

    if-eq p0, v0, :cond_27

    .line 781
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid minorVersion: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiBackupDataV1Parser"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 782
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    .line 779
    :cond_27
    sget-object p0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->IP_CONFIGURATION_LAST_MINOR_SUPPORTED_TAGS:Ljava/util/Set;

    return-object p0
.end method

.method private static getSupportedWifiConfigurationTags(I)Ljava/util/Set;
    .registers 3

    if-eqz p0, :cond_36

    const/4 v0, 0x1

    if-eq p0, v0, :cond_33

    const/4 v0, 0x2

    if-eq p0, v0, :cond_30

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2d

    const/4 v0, 0x4

    if-eq p0, v0, :cond_2a

    const/4 v0, 0x5

    if-eq p0, v0, :cond_27

    .line 493
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid minorVersion: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiBackupDataV1Parser"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    .line 491
    :cond_27
    sget-object p0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->WIFI_CONFIGURATION_MINOR_V5_SUPPORTED_TAGS:Ljava/util/Set;

    return-object p0

    .line 489
    :cond_2a
    sget-object p0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->WIFI_CONFIGURATION_MINOR_V4_SUPPORTED_TAGS:Ljava/util/Set;

    return-object p0

    .line 487
    :cond_2d
    sget-object p0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->WIFI_CONFIGURATION_MINOR_V3_SUPPORTED_TAGS:Ljava/util/Set;

    return-object p0

    .line 485
    :cond_30
    sget-object p0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->WIFI_CONFIGURATION_MINOR_V2_SUPPORTED_TAGS:Ljava/util/Set;

    return-object p0

    .line 483
    :cond_33
    sget-object p0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->WIFI_CONFIGURATION_MINOR_V1_SUPPORTED_TAGS:Ljava/util/Set;

    return-object p0

    .line 481
    :cond_36
    sget-object p0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->WIFI_CONFIGURATION_MINOR_V0_SUPPORTED_TAGS:Ljava/util/Set;

    return-object p0
.end method

.method private static parseIpConfigurationFromXml(Lorg/xmlpull/v1/XmlPullParser;II)Landroid/net/IpConfiguration;
    .registers 23

    .line 600
    invoke-static/range {p2 .. p2}, Lcom/android/server/wifi/WifiBackupDataV1Parser;->getSupportedIpConfigurationTags(I)Ljava/util/Set;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, -0x1

    const/4 v12, 0x0

    .line 614
    :goto_e
    invoke-static/range {p0 .. p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v13

    const-string v14, "WifiBackupDataV1Parser"

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v1, 0x1

    if-nez v13, :cond_121

    .line 615
    new-array v13, v1, [Ljava/lang/String;

    move-object/from16 v15, p0

    .line 616
    invoke-static {v15, v13}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v18

    .line 617
    aget-object v2, v13, v16

    if-eqz v2, :cond_11b

    .line 623
    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v19

    if-nez v19, :cond_44

    .line 624
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v13, "Unsupported tag + \""

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\" found in <IpConfiguration> section, ignoring."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_e

    .line 633
    :cond_44
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v14

    sparse-switch v14, :sswitch_data_242

    :goto_4e
    const/4 v14, -0x1

    goto/16 :goto_c3

    :sswitch_51
    const-string v1, "ProxySettings"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5a

    goto :goto_4e

    :cond_5a
    const/16 v14, 0x9

    goto/16 :goto_c3

    :sswitch_5e
    const-string v1, "ProxyExclusionList"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    goto :goto_4e

    :cond_67
    const/16 v14, 0x8

    goto/16 :goto_c3

    :sswitch_6b
    const-string v1, "ProxyPort"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_74

    goto :goto_4e

    :cond_74
    const/4 v14, 0x7

    goto :goto_c3

    :sswitch_76
    const-string v1, "ProxyHost"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7f

    goto :goto_4e

    :cond_7f
    const/4 v14, 0x6

    goto :goto_c3

    :sswitch_81
    const-string v1, "GatewayAddress"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8a

    goto :goto_4e

    :cond_8a
    const/4 v14, 0x5

    goto :goto_c3

    :sswitch_8c
    const-string v1, "IpAssignment"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_95

    goto :goto_4e

    :cond_95
    const/4 v14, 0x4

    goto :goto_c3

    :sswitch_97
    const-string v1, "ProxyPac"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a0

    goto :goto_4e

    :cond_a0
    const/4 v14, 0x3

    goto :goto_c3

    :sswitch_a2
    const-string v1, "LinkPrefixLength"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ab

    goto :goto_4e

    :cond_ab
    const/4 v14, 0x2

    goto :goto_c3

    :sswitch_ad
    const-string v14, "LinkAddress"

    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b6

    goto :goto_4e

    :cond_b6
    move v14, v1

    goto :goto_c3

    :sswitch_b8
    const-string v1, "DNSServers"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c1

    goto :goto_4e

    :cond_c1
    move/from16 v14, v16

    :goto_c3
    packed-switch v14, :pswitch_data_26c

    .line 666
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    aget-object v1, v13, v16

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown value name found: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 650
    :pswitch_dc
    check-cast v18, Ljava/lang/String;

    move-object/from16 v6, v18

    goto/16 :goto_e

    .line 659
    :pswitch_e2
    check-cast v18, Ljava/lang/String;

    move-object/from16 v12, v18

    goto/16 :goto_e

    .line 656
    :pswitch_e8
    check-cast v18, Ljava/lang/Integer;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move v11, v1

    goto/16 :goto_e

    .line 653
    :pswitch_f1
    check-cast v18, Ljava/lang/String;

    move-object/from16 v8, v18

    goto/16 :goto_e

    .line 644
    :pswitch_f7
    check-cast v18, Ljava/lang/String;

    move-object/from16 v7, v18

    goto/16 :goto_e

    .line 635
    :pswitch_fd
    check-cast v18, Ljava/lang/String;

    move-object/from16 v3, v18

    goto/16 :goto_e

    .line 662
    :pswitch_103
    check-cast v18, Ljava/lang/String;

    move-object/from16 v9, v18

    goto/16 :goto_e

    .line 641
    :pswitch_109
    check-cast v18, Ljava/lang/Integer;

    move-object/from16 v5, v18

    goto/16 :goto_e

    .line 638
    :pswitch_10f
    check-cast v18, Ljava/lang/String;

    move-object/from16 v4, v18

    goto/16 :goto_e

    .line 647
    :pswitch_115
    check-cast v18, [Ljava/lang/String;

    move-object/from16 v10, v18

    goto/16 :goto_e

    .line 619
    :cond_11b
    const-string v0, "Missing value name"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v17

    .line 672
    :cond_121
    new-instance v0, Landroid/net/IpConfiguration;

    invoke-direct {v0}, Landroid/net/IpConfiguration;-><init>()V

    if-eqz v3, :cond_23b

    .line 676
    invoke-static {v3}, Landroid/net/IpConfiguration$IpAssignment;->valueOf(Ljava/lang/String;)Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v2

    .line 677
    invoke-virtual {v0, v2}, Landroid/net/IpConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    .line 678
    sget-object v3, Lcom/android/server/wifi/WifiBackupDataV1Parser$1;->$SwitchMap$android$net$IpConfiguration$IpAssignment:[I

    invoke-virtual {v2}, Landroid/net/IpConfiguration$IpAssignment;->ordinal()I

    move-result v13

    aget v3, v3, v13

    if-eq v3, v1, :cond_147

    const/4 v13, 0x2

    if-eq v3, v13, :cond_1d0

    const/4 v4, 0x3

    if-ne v3, v4, :cond_141

    goto/16 :goto_1d0

    .line 715
    :cond_141
    const-string v0, "Unknown ip assignment type: "

    invoke-static {v0, v2}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v17

    .line 680
    :cond_147
    new-instance v2, Landroid/net/StaticIpConfiguration$Builder;

    invoke-direct {v2}, Landroid/net/StaticIpConfiguration$Builder;-><init>()V

    if-eqz v4, :cond_17a

    if-eqz v5, :cond_17a

    .line 682
    new-instance v3, Landroid/net/LinkAddress;

    .line 683
    invoke-static {v4}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v4

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 684
    invoke-virtual {v3}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    instance-of v4, v4, Ljava/net/Inet4Address;

    if-eqz v4, :cond_169

    .line 685
    invoke-virtual {v2, v3}, Landroid/net/StaticIpConfiguration$Builder;->setIpAddress(Landroid/net/LinkAddress;)Landroid/net/StaticIpConfiguration$Builder;

    goto :goto_17a

    .line 687
    :cond_169
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Non-IPv4 address: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_17a
    :goto_17a
    if-eqz v7, :cond_1ae

    .line 691
    invoke-static {v7}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    .line 692
    new-instance v4, Landroid/net/RouteInfo;

    move-object/from16 v5, v17

    invoke-direct {v4, v5, v3, v5, v1}, Landroid/net/RouteInfo;-><init>(Landroid/net/IpPrefix;Ljava/net/InetAddress;Ljava/lang/String;I)V

    .line 693
    invoke-virtual {v4}, Landroid/net/RouteInfo;->isDefaultRoute()Z

    move-result v5

    if-eqz v5, :cond_19d

    .line 694
    invoke-virtual {v4}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v5

    instance-of v5, v5, Ljava/net/Inet4Address;

    if-eqz v5, :cond_19d

    .line 695
    invoke-virtual {v2, v3}, Landroid/net/StaticIpConfiguration$Builder;->setGateway(Ljava/net/InetAddress;)Landroid/net/StaticIpConfiguration$Builder;

    goto :goto_1ae

    .line 697
    :cond_19d
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Non-IPv4 default route: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1ae
    :goto_1ae
    if-eqz v10, :cond_1c9

    .line 701
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 702
    array-length v4, v10

    move/from16 v5, v16

    :goto_1b8
    if-ge v5, v4, :cond_1c6

    aget-object v7, v10, v5

    .line 704
    invoke-static {v7}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v7

    .line 705
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1b8

    .line 707
    :cond_1c6
    invoke-virtual {v2, v3}, Landroid/net/StaticIpConfiguration$Builder;->setDnsServers(Ljava/lang/Iterable;)Landroid/net/StaticIpConfiguration$Builder;

    .line 709
    :cond_1c9
    invoke-virtual {v2}, Landroid/net/StaticIpConfiguration$Builder;->build()Landroid/net/StaticIpConfiguration;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/net/IpConfiguration;->setStaticIpConfiguration(Landroid/net/StaticIpConfiguration;)V

    :cond_1d0
    :goto_1d0
    if-eqz v6, :cond_233

    .line 723
    invoke-static {v6}, Landroid/net/IpConfiguration$ProxySettings;->valueOf(Ljava/lang/String;)Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v2

    .line 724
    invoke-virtual {v0, v2}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    .line 725
    sget-object v3, Lcom/android/server/wifi/WifiBackupDataV1Parser$1;->$SwitchMap$android$net$IpConfiguration$ProxySettings:[I

    invoke-virtual {v2}, Landroid/net/IpConfiguration$ProxySettings;->ordinal()I

    move-result v4

    aget v3, v3, v4

    if-eq v3, v1, :cond_20c

    const/4 v13, 0x2

    if-eq v3, v13, :cond_1f6

    const/4 v4, 0x3

    if-eq v3, v4, :cond_1f5

    const/4 v1, 0x4

    if-ne v3, v1, :cond_1ed

    goto :goto_1f5

    .line 756
    :cond_1ed
    const-string v0, "Unknown proxy settings type: "

    invoke-static {v0, v2}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/16 v17, 0x0

    return-object v17

    :cond_1f5
    :goto_1f5
    return-object v0

    :cond_1f6
    const/16 v17, 0x0

    if-eqz v9, :cond_206

    .line 750
    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-static {v1}, Landroid/net/ProxyInfo;->buildPacProxy(Landroid/net/Uri;)Landroid/net/ProxyInfo;

    move-result-object v1

    .line 749
    invoke-virtual {v0, v1}, Landroid/net/IpConfiguration;->setHttpProxy(Landroid/net/ProxyInfo;)V

    return-object v0

    .line 746
    :cond_206
    const-string v0, "ProxyPac was missing in IpConfiguration section"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v17

    :cond_20c
    const/16 v17, 0x0

    if-eqz v8, :cond_22d

    const/4 v1, -0x1

    if-eq v11, v1, :cond_227

    if-eqz v12, :cond_221

    .line 742
    invoke-static {v12}, Lcom/android/server/wifi/WifiBackupDataV1Parser;->parseProxyExclusionListString(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 740
    invoke-static {v8, v11, v1}, Landroid/net/ProxyInfo;->buildDirectProxy(Ljava/lang/String;ILjava/util/List;)Landroid/net/ProxyInfo;

    move-result-object v1

    .line 739
    invoke-virtual {v0, v1}, Landroid/net/IpConfiguration;->setHttpProxy(Landroid/net/ProxyInfo;)V

    return-object v0

    .line 736
    :cond_221
    const-string v0, "ProxyExclusionList was missing in IpConfiguration section"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v17

    .line 732
    :cond_227
    const-string v0, "ProxyPort was missing in IpConfiguration section"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v17

    .line 728
    :cond_22d
    const-string v0, "ProxyHost was missing in IpConfiguration section"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v17

    :cond_233
    const/16 v17, 0x0

    .line 720
    const-string v0, "ProxySettings was missing in IpConfiguration section"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v17

    .line 674
    :cond_23b
    const-string v0, "IpAssignment was missing in IpConfiguration section"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v17

    nop

    :sswitch_data_242
    .sparse-switch
        -0x682643b9 -> :sswitch_b8
        -0x5aa5e186 -> :sswitch_ad
        -0x574fbaae -> :sswitch_a2
        -0x36de6c9c -> :sswitch_97
        0x9b3bf74 -> :sswitch_8c
        0x3331e530 -> :sswitch_81
        0x5b0d6d16 -> :sswitch_76
        0x5b110fef -> :sswitch_6b
        0x73a44fde -> :sswitch_5e
        0x7559cc91 -> :sswitch_51
    .end sparse-switch

    :pswitch_data_26c
    .packed-switch 0x0
        :pswitch_115
        :pswitch_10f
        :pswitch_109
        :pswitch_103
        :pswitch_fd
        :pswitch_f7
        :pswitch_f1
        :pswitch_e8
        :pswitch_e2
        :pswitch_dc
    .end packed-switch
.end method

.method private parseNetworkConfigurationFromXml(Lorg/xmlpull/v1/XmlPullParser;II)Landroid/net/wifi/WifiConfiguration;
    .registers 6

    add-int/lit8 v0, p3, 0x1

    .line 243
    const-string v1, "WifiConfiguration"

    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithName(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)V

    add-int/lit8 p3, p3, 0x2

    .line 247
    invoke-direct {p0, p1, p3, p2}, Lcom/android/server/wifi/WifiBackupDataV1Parser;->parseWifiConfigurationFromXml(Lorg/xmlpull/v1/XmlPullParser;II)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_11

    const/4 p0, 0x0

    return-object p0

    .line 252
    :cond_11
    const-string v1, "IpConfiguration"

    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithName(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)V

    .line 254
    invoke-static {p1, p3, p2}, Lcom/android/server/wifi/WifiBackupDataV1Parser;->parseIpConfigurationFromXml(Lorg/xmlpull/v1/XmlPullParser;II)Landroid/net/IpConfiguration;

    move-result-object p1

    .line 256
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiConfiguration;->setIpConfiguration(Landroid/net/IpConfiguration;)V

    return-object p0
.end method

.method private static parseProxyExclusionListString(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    if-nez p0, :cond_5

    .line 582
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 584
    :cond_5
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static parseSecurityParamsFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/SecurityParams;
    .registers 10

    const/4 v0, 0x0

    move-object v1, v0

    .line 525
    :goto_2
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v2

    if-nez v2, :cond_92

    const/4 v2, 0x1

    .line 526
    new-array v3, v2, [Ljava/lang/String;

    .line 527
    invoke-static {p0, v3}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    .line 528
    aget-object v3, v3, v5

    if-eqz v3, :cond_8c

    .line 532
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, -0x1

    sparse-switch v6, :sswitch_data_94

    :goto_1f
    move v2, v7

    goto :goto_4a

    :sswitch_21
    const-string v2, "SaeIsH2eOnlyMode"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a

    goto :goto_1f

    :cond_2a
    const/4 v2, 0x3

    goto :goto_4a

    :sswitch_2c
    const-string v2, "SecurityType"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    goto :goto_1f

    :cond_35
    const/4 v2, 0x2

    goto :goto_4a

    :sswitch_37
    const-string v5, "IsAddedByAutoUpgrade"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4a

    goto :goto_1f

    :sswitch_40
    const-string v2, "SaeIsPkOnlyMode"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_49

    goto :goto_1f

    :cond_49
    move v2, v5

    :cond_4a
    :goto_4a
    const-string v3, "Missing security type."

    packed-switch v2, :pswitch_data_a6

    goto :goto_2

    :pswitch_50
    if-eqz v1, :cond_5c

    .line 538
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->enableSaeH2eOnlyMode(Z)V

    goto :goto_2

    .line 537
    :cond_5c
    invoke-static {v3}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v0

    .line 534
    :pswitch_60
    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v1

    goto :goto_2

    :pswitch_6b
    if-eqz v1, :cond_77

    .line 546
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->setIsAddedByAutoUpgrade(Z)V

    goto :goto_2

    .line 545
    :cond_77
    invoke-static {v3}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v0

    :pswitch_7b
    if-eqz v1, :cond_88

    .line 542
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->enableSaePkOnlyMode(Z)V

    goto/16 :goto_2

    .line 541
    :cond_88
    invoke-static {v3}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v0

    .line 530
    :cond_8c
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v0

    :cond_92
    return-object v1

    nop

    :sswitch_data_94
    .sparse-switch
        -0x42abe755 -> :sswitch_40
        -0x354599a0 -> :sswitch_37
        0x39f82eba -> :sswitch_2c
        0x61468769 -> :sswitch_21
    .end sparse-switch

    :pswitch_data_a6
    .packed-switch 0x0
        :pswitch_7b
        :pswitch_6b
        :pswitch_60
        :pswitch_50
    .end packed-switch
.end method

.method private static parseSecurityParamsListFromXml(Lorg/xmlpull/v1/XmlPullParser;ILandroid/net/wifi/WifiConfiguration;)V
    .registers 6

    .line 563
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 564
    :cond_5
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_27

    .line 565
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    const-string v2, "SecurityParams"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    goto :goto_5

    :cond_1b
    add-int/lit8 v1, p1, 0x1

    .line 567
    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiBackupDataV1Parser;->parseSecurityParamsFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/SecurityParams;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 569
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 574
    :cond_27
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_30

    .line 575
    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Ljava/util/List;)V

    :cond_30
    return-void
.end method

.method private parseWifiConfigurationFromXml(Lorg/xmlpull/v1/XmlPullParser;II)Landroid/net/wifi/WifiConfiguration;
    .registers 5

    .line 266
    invoke-static {p1, p2, p3}, Lcom/android/server/wifi/WifiBackupDataV1Parser;->parseWifiConfigurationFromXmlInternal(Lorg/xmlpull/v1/XmlPullParser;II)Landroid/util/Pair;

    move-result-object p0

    if-eqz p0, :cond_39

    .line 267
    iget-object p1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz p1, :cond_39

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-nez p0, :cond_f

    goto :goto_39

    .line 270
    :cond_f
    check-cast p1, Ljava/lang/String;

    .line 271
    check-cast p0, Landroid/net/wifi/WifiConfiguration;

    .line 272
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object p2

    .line 273
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_38

    .line 276
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Configuration key does not match. Retrieved: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", Calculated: "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiBackupDataV1Parser"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_38
    return-object p0

    :cond_39
    :goto_39
    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseWifiConfigurationFromXmlInternal(Lorg/xmlpull/v1/XmlPullParser;II)Landroid/util/Pair;
    .registers 14

    .line 345
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 347
    invoke-static {p2}, Lcom/android/server/wifi/WifiBackupDataV1Parser;->getSupportedWifiConfigurationTags(I)Ljava/util/Set;

    move-result-object p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, v1

    move v3, v2

    .line 350
    :goto_d
    :pswitch_d
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v5

    const/4 v6, 0x6

    const/4 v7, 0x1

    if-nez v5, :cond_253

    .line 353
    const-string v5, "name"

    invoke-interface {p0, v1, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2e

    .line 354
    new-array v5, v7, [Ljava/lang/String;

    .line 355
    invoke-static {p0, v5}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 356
    aget-object v5, v5, v2

    if-eqz v5, :cond_28

    goto :goto_35

    .line 358
    :cond_28
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v1

    .line 361
    :cond_2e
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_24d

    move-object v8, v1

    .line 368
    :goto_35
    invoke-interface {p2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_54

    .line 369
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Unsupported tag + \""

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\" found in <WifiConfiguration> section, ignoring."

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "WifiBackupDataV1Parser"

    invoke-static {v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d

    .line 375
    :cond_54
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v9

    const/4 v10, -0x1

    sparse-switch v9, :sswitch_data_26e

    :goto_5f
    move v6, v10

    goto/16 :goto_17a

    :sswitch_62
    const-string v6, "RequirePMF"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6b

    goto :goto_5f

    :cond_6b
    const/16 v6, 0x15

    goto/16 :goto_17a

    :sswitch_6f
    const-string v6, "HiddenSSID"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_78

    goto :goto_5f

    :cond_78
    const/16 v6, 0x14

    goto/16 :goto_17a

    :sswitch_7c
    const-string v6, "WEPKeys"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_85

    goto :goto_5f

    :cond_85
    const/16 v6, 0x13

    goto/16 :goto_17a

    :sswitch_89
    const-string v6, "WEPTxKeyIndex"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_92

    goto :goto_5f

    :cond_92
    const/16 v6, 0x12

    goto/16 :goto_17a

    :sswitch_96
    const-string v6, "AllowedAuthAlgos"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9f

    goto :goto_5f

    :cond_9f
    const/16 v6, 0x11

    goto/16 :goto_17a

    :sswitch_a3
    const-string v6, "ConfigKey"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_ac

    goto :goto_5f

    :cond_ac
    const/16 v6, 0x10

    goto/16 :goto_17a

    :sswitch_b0
    const-string v6, "PreSharedKey"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b9

    goto :goto_5f

    :cond_b9
    const/16 v6, 0xf

    goto/16 :goto_17a

    :sswitch_bd
    const-string v6, "AllowedGroupCiphers"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c6

    goto :goto_5f

    :cond_c6
    const/16 v6, 0xe

    goto/16 :goto_17a

    :sswitch_ca
    const-string v6, "NumRebootsSinceLastUse"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d3

    goto :goto_5f

    :cond_d3
    const/16 v6, 0xd

    goto/16 :goto_17a

    :sswitch_d7
    const-string v6, "AllowedPairwiseCiphers"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_e1

    goto/16 :goto_5f

    :cond_e1
    const/16 v6, 0xc

    goto/16 :goto_17a

    :sswitch_e5
    const-string v6, "RepeaterEnabled"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_ef

    goto/16 :goto_5f

    :cond_ef
    const/16 v6, 0xb

    goto/16 :goto_17a

    :sswitch_f3
    const-string v6, "EnableWifi7"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_fd

    goto/16 :goto_5f

    :cond_fd
    const/16 v6, 0xa

    goto/16 :goto_17a

    :sswitch_101
    const-string v6, "SSID"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_10b

    goto/16 :goto_5f

    :cond_10b
    const/16 v6, 0x9

    goto/16 :goto_17a

    :sswitch_10f
    const-string v6, "MeteredOverride"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_119

    goto/16 :goto_5f

    :cond_119
    const/16 v6, 0x8

    goto/16 :goto_17a

    :sswitch_11d
    const-string v6, "AllowedToUpdateByOtherUsers"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_127

    goto/16 :goto_5f

    :cond_127
    const/4 v6, 0x7

    goto :goto_17a

    :sswitch_129
    const-string v9, "AllowedProtocols"

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_17a

    goto/16 :goto_5f

    :sswitch_133
    const-string v6, "AutoJoinEnabled"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_13d

    goto/16 :goto_5f

    :cond_13d
    const/4 v6, 0x5

    goto :goto_17a

    :sswitch_13f
    const-string v6, "SecurityParamsList"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_149

    goto/16 :goto_5f

    :cond_149
    const/4 v6, 0x4

    goto :goto_17a

    :sswitch_14b
    const-string v6, "DeletionPriority"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_155

    goto/16 :goto_5f

    :cond_155
    const/4 v6, 0x3

    goto :goto_17a

    :sswitch_157
    const-string v6, "SendDhcpHostname"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_161

    goto/16 :goto_5f

    :cond_161
    const/4 v6, 0x2

    goto :goto_17a

    :sswitch_163
    const-string v6, "AllowedKeyMgmt"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_16d

    goto/16 :goto_5f

    :cond_16d
    move v6, v7

    goto :goto_17a

    :sswitch_16f
    const-string v6, "Shared"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_179

    goto/16 :goto_5f

    :cond_179
    move v6, v2

    :cond_17a
    :goto_17a
    packed-switch v6, :pswitch_data_2c8

    .line 456
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string p1, "Unknown value name found: "

    invoke-virtual {p1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 395
    :pswitch_189
    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v0, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    goto/16 :goto_d

    .line 392
    :pswitch_193
    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    goto/16 :goto_d

    .line 386
    :pswitch_19d
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    invoke-static {v8, v5}, Lcom/android/server/wifi/WifiBackupDataV1Parser;->populateWepKeysFromXmlValue(Ljava/lang/Object;[Ljava/lang/String;)V

    goto/16 :goto_d

    .line 389
    :pswitch_1a4
    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v0, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    goto/16 :goto_d

    .line 406
    :pswitch_1ae
    check-cast v8, [B

    .line 407
    invoke-static {v8}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v5

    iput-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    goto/16 :goto_d

    .line 377
    :pswitch_1b8
    check-cast v8, Ljava/lang/String;

    move-object v4, v8

    goto/16 :goto_d

    .line 383
    :pswitch_1bd
    check-cast v8, Ljava/lang/String;

    iput-object v8, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto/16 :goto_d

    .line 410
    :pswitch_1c3
    check-cast v8, [B

    .line 411
    invoke-static {v8}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v5

    iput-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    goto/16 :goto_d

    .line 431
    :pswitch_1cd
    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v0, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    goto/16 :goto_d

    .line 414
    :pswitch_1d7
    check-cast v8, [B

    .line 416
    invoke-static {v8}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v5

    iput-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    goto/16 :goto_d

    .line 438
    :pswitch_1e1
    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v0, v5}, Landroid/net/wifi/WifiConfiguration;->setRepeaterEnabled(Z)V

    goto/16 :goto_d

    .line 441
    :pswitch_1ec
    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v0, v5}, Landroid/net/wifi/WifiConfiguration;->setWifi7Enabled(Z)V

    goto/16 :goto_d

    .line 380
    :pswitch_1f7
    check-cast v8, Ljava/lang/String;

    iput-object v8, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    goto/16 :goto_d

    .line 422
    :pswitch_1fd
    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    goto/16 :goto_d

    .line 402
    :pswitch_207
    check-cast v8, [B

    .line 403
    invoke-static {v8}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v5

    iput-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    goto/16 :goto_d

    .line 425
    :pswitch_211
    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v0, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    goto/16 :goto_d

    :pswitch_21b
    add-int/lit8 v5, p1, 0x1

    .line 434
    invoke-static {p0, v5, v0}, Lcom/android/server/wifi/WifiBackupDataV1Parser;->parseSecurityParamsListFromXml(Lorg/xmlpull/v1/XmlPullParser;ILandroid/net/wifi/WifiConfiguration;)V

    goto/16 :goto_d

    .line 428
    :pswitch_222
    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/net/wifi/WifiConfiguration;->setDeletionPriority(I)V

    goto/16 :goto_d

    .line 444
    :pswitch_22d
    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/wifi/WifiConfiguration;->setSendDhcpHostnameEnabled(Z)V

    move v3, v7

    goto/16 :goto_d

    .line 398
    :pswitch_239
    check-cast v8, [B

    .line 399
    invoke-static {v8}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v5

    iput-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    goto/16 :goto_d

    .line 419
    :pswitch_243
    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    goto/16 :goto_d

    .line 363
    :cond_24d
    const-string p0, "Unexpected null tag found"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v1

    :cond_253
    if-nez v3, :cond_265

    .line 463
    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    if-nez p0, :cond_262

    .line 464
    invoke-virtual {v0, v6}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    if-nez p0, :cond_262

    move v2, v7

    .line 462
    :cond_262
    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiConfiguration;->setSendDhcpHostnameEnabled(Z)V

    .line 466
    :cond_265
    invoke-static {v0}, Lcom/android/server/wifi/WifiBackupDataV1Parser;->clearAnyKnownIssuesInParsedConfiguration(Landroid/net/wifi/WifiConfiguration;)V

    .line 467
    invoke-static {v4, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_26e
    .sparse-switch
        -0x6c76677b -> :sswitch_16f
        -0x659a62e8 -> :sswitch_163
        -0x613d5cf4 -> :sswitch_157
        -0x507ea84e -> :sswitch_14b
        -0x4d09153c -> :sswitch_13f
        -0x1f788e98 -> :sswitch_133
        -0xaccfbcd -> :sswitch_129
        -0x6c5ac85 -> :sswitch_11d
        -0x30d364c -> :sswitch_10f
        0x26fb7b -> :sswitch_101
        0xdc9bfdf -> :sswitch_f3
        0x27ae9279 -> :sswitch_e5
        0x28b290c2 -> :sswitch_d7
        0x2a21d5bf -> :sswitch_ca
        0x2bece1f1 -> :sswitch_bd
        0x2f81ec77 -> :sswitch_b0
        0x477ee39d -> :sswitch_a3
        0x6e54cb10 -> :sswitch_96
        0x718ded39 -> :sswitch_89
        0x74878056 -> :sswitch_7c
        0x752c9045 -> :sswitch_6f
        0x7fc65a84 -> :sswitch_62
    .end sparse-switch

    :pswitch_data_2c8
    .packed-switch 0x0
        :pswitch_243
        :pswitch_239
        :pswitch_22d
        :pswitch_222
        :pswitch_21b
        :pswitch_211
        :pswitch_207
        :pswitch_d
        :pswitch_1fd
        :pswitch_1f7
        :pswitch_1ec
        :pswitch_1e1
        :pswitch_1d7
        :pswitch_1cd
        :pswitch_1c3
        :pswitch_1bd
        :pswitch_1b8
        :pswitch_1ae
        :pswitch_1a4
        :pswitch_19d
        :pswitch_193
        :pswitch_189
    .end packed-switch
.end method

.method private static populateWepKeysFromXmlValue(Ljava/lang/Object;[Ljava/lang/String;)V
    .registers 4

    .line 505
    check-cast p0, [Ljava/lang/String;

    if-nez p0, :cond_5

    goto :goto_20

    .line 509
    :cond_5
    array-length v0, p0

    array-length v1, p1

    if-ne v0, v1, :cond_21

    const/4 v0, 0x0

    .line 513
    :goto_a
    array-length v1, p1

    if-ge v0, v1, :cond_20

    .line 514
    aget-object v1, p0, v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_19

    const/4 v1, 0x0

    .line 515
    aput-object v1, p1, v0

    goto :goto_1d

    .line 517
    :cond_19
    aget-object v1, p0, v0

    aput-object v1, p1, v0

    :goto_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_20
    :goto_20
    return-void

    .line 510
    :cond_21
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    array-length p0, p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid Wep Keys length: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getHighestSupportedMinorVersion()I
    .registers 1

    .line 227
    sget p0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->HIGHEST_SUPPORTED_MINOR_VERSION:I

    return p0
.end method

.method public parseNetworkConfigurationsFromXml(Lorg/xmlpull/v1/XmlPullParser;II)Ljava/util/List;
    .registers 8

    .line 204
    sget v0, Lcom/android/server/wifi/WifiBackupDataV1Parser;->HIGHEST_SUPPORTED_MINOR_VERSION:I

    if-le p3, v0, :cond_5

    move p3, v0

    .line 208
    :cond_5
    const-string v0, "NetworkList"

    invoke-static {p1, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithName(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)V

    add-int/lit8 p2, p2, 0x1

    .line 212
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 213
    :cond_11
    :goto_11
    const-string v1, "Network"

    invoke-static {p1, v1, p2}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithNameOrEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 216
    invoke-direct {p0, p1, p3, p2}, Lcom/android/server/wifi/WifiBackupDataV1Parser;->parseNetworkConfigurationFromXml(Lorg/xmlpull/v1/XmlPullParser;II)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 218
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Parsed Configuration: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiBackupDataV1Parser"

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_3a
    return-object v0
.end method
