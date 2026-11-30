.class public abstract Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;
.super Ljava/lang/Object;
.source "XmlUtil.java"


# direct methods
.method private static covertMacAddressListToStringList(Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 741
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 742
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/MacAddress;

    .line 743
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1d
    return-object v0
.end method

.method private static covertStringListToMacAddressList(Ljava/util/List;)Ljava/util/List;
    .registers 5

    .line 749
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 750
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 752
    :try_start_15
    invoke-static {v1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_1c} :catch_1d

    goto :goto_9

    .line 754
    :catch_1d
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid BSSID String: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiXmlUtil"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    :cond_31
    return-object v0
.end method

.method public static parseFromXml(Lorg/xmlpull/v1/XmlPullParser;IZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;ZLcom/android/server/wifi/util/WifiPermissionsUtil;)Landroid/util/Pair;
    .registers 36

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    .line 910
    new-instance v4, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v4}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    const/4 v5, 0x0

    move-object v10, v5

    move-object v11, v10

    move-object v12, v11

    move-object v13, v12

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 921
    :goto_15
    invoke-static/range {p0 .. p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v14

    if-nez v14, :cond_6d3

    .line 922
    const-string v14, "name"

    invoke-interface {v0, v5, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v16, v5

    const-string v5, "WEPKeys"

    const/16 v17, 0x0

    const-string v6, "DppConnector"

    const-string v15, "DppCSignKey"

    move/from16 v18, v7

    const-string v7, "DppPrivateEcKey"

    move/from16 v19, v8

    const-string v8, "PreSharedKey"

    move/from16 v20, v9

    const-string v9, "DppNetAccessKey"

    const/16 v21, 0x7

    const/16 v22, 0x5

    const/16 v23, 0x4

    const/16 v24, -0x1

    const/16 v25, 0x2

    move-object/from16 v26, v14

    const-string v14, "WifiXmlUtil"

    if-eqz v26, :cond_5dc

    move-object/from16 v26, v10

    move-object/from16 v27, v11

    const/4 v10, 0x1

    .line 924
    new-array v11, v10, [Ljava/lang/String;

    .line 925
    invoke-static {v0, v11}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v28, v11

    .line 926
    aget-object v11, v28, v17

    if-eqz v11, :cond_5d6

    .line 929
    invoke-virtual {v11}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v29

    sparse-switch v29, :sswitch_data_764

    :goto_62
    move/from16 v15, v24

    goto/16 :goto_38c

    :sswitch_66
    const-string v5, "RequirePMF"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6f

    goto :goto_62

    :cond_6f
    const/16 v15, 0x3b

    goto/16 :goto_38c

    :sswitch_73
    const-string v5, "AllowedSuiteBCiphers"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7c

    goto :goto_62

    :cond_7c
    const/16 v15, 0x3a

    goto/16 :goto_38c

    :sswitch_80
    const-string v5, "ProviderFriendlyName"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_89

    goto :goto_62

    :cond_89
    const/16 v15, 0x39

    goto/16 :goto_38c

    :sswitch_8d
    const-string v5, "HiddenSSID"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_96

    goto :goto_62

    :cond_96
    const/16 v15, 0x38

    goto/16 :goto_38c

    :sswitch_9a
    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a1

    goto :goto_62

    :cond_a1
    const/16 v15, 0x37

    goto/16 :goto_38c

    :sswitch_a5
    const-string v5, "WEPTxKeyIndex"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ae

    goto :goto_62

    :cond_ae
    const/16 v15, 0x36

    goto/16 :goto_38c

    :sswitch_b2
    const-string v5, "AllowedAuthAlgos"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_bb

    goto :goto_62

    :cond_bb
    const/16 v15, 0x35

    goto/16 :goto_38c

    :sswitch_bf
    const-string v5, "OemPrivate"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c8

    goto :goto_62

    :cond_c8
    const/16 v15, 0x34

    goto/16 :goto_38c

    :sswitch_cc
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d3

    goto :goto_62

    :cond_d3
    const/16 v15, 0x33

    goto/16 :goto_38c

    :sswitch_d7
    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_de

    goto :goto_62

    :cond_de
    const/16 v15, 0x32

    goto/16 :goto_38c

    :sswitch_e2
    const-string v5, "CreatorName"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ec

    goto/16 :goto_62

    :cond_ec
    const/16 v15, 0x31

    goto/16 :goto_38c

    :sswitch_f0
    const-string v5, "CarrierMerged"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_fa

    goto/16 :goto_62

    :cond_fa
    const/16 v15, 0x30

    goto/16 :goto_38c

    :sswitch_fe
    const-string v5, "LastUpdateUid"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_108

    goto/16 :goto_62

    :cond_108
    const/16 v15, 0x2f

    goto/16 :goto_38c

    :sswitch_10c
    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_114

    goto/16 :goto_62

    :cond_114
    const/16 v15, 0x2e

    goto/16 :goto_38c

    :sswitch_118
    const-string v5, "ConfigKey"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_122

    goto/16 :goto_62

    :cond_122
    const/16 v15, 0x2d

    goto/16 :goto_38c

    :sswitch_126
    const-string v5, "PersistentMacRandomizationSeed"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_130

    goto/16 :goto_62

    :cond_130
    const/16 v15, 0x2c

    goto/16 :goto_38c

    :sswitch_134
    const-string v5, "IsRestricted"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_13e

    goto/16 :goto_62

    :cond_13e
    const/16 v15, 0x2b

    goto/16 :goto_38c

    :sswitch_142
    const-string v5, "LinkedNetworksList"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_14c

    goto/16 :goto_62

    :cond_14c
    const/16 v15, 0x2a

    goto/16 :goto_38c

    :sswitch_150
    const-string v5, "UseExternalScores"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_15a

    goto/16 :goto_62

    :cond_15a
    const/16 v15, 0x29

    goto/16 :goto_38c

    :sswitch_15e
    const-string v5, "SubscriptionGroup"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_168

    goto/16 :goto_62

    :cond_168
    const/16 v15, 0x28

    goto/16 :goto_38c

    :sswitch_16c
    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_174

    goto/16 :goto_62

    :cond_174
    const/16 v15, 0x27

    goto/16 :goto_38c

    :sswitch_178
    const-string v5, "AllowedGroupCiphers"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_182

    goto/16 :goto_62

    :cond_182
    const/16 v15, 0x26

    goto/16 :goto_38c

    :sswitch_186
    const-string v5, "NumRebootsSinceLastUse"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_190

    goto/16 :goto_62

    :cond_190
    const/16 v15, 0x25

    goto/16 :goto_38c

    :sswitch_194
    const-string v5, "AllowedPairwiseCiphers"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_19e

    goto/16 :goto_62

    :cond_19e
    const/16 v15, 0x24

    goto/16 :goto_38c

    :sswitch_1a2
    const-string v5, "RepeaterEnabled"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1ac

    goto/16 :goto_62

    :cond_1ac
    const/16 v15, 0x23

    goto/16 :goto_38c

    :sswitch_1b0
    const-string v5, "Trusted"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1ba

    goto/16 :goto_62

    :cond_1ba
    const/16 v15, 0x22

    goto/16 :goto_38c

    :sswitch_1be
    const-string v5, "bssidAllowList"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1c8

    goto/16 :goto_62

    :cond_1c8
    const/16 v15, 0x21

    goto/16 :goto_38c

    :sswitch_1cc
    const-string v5, "SubscriptionId"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1d6

    goto/16 :goto_62

    :cond_1d6
    const/16 v15, 0x20

    goto/16 :goto_38c

    :sswitch_1da
    const-string v5, "EnableWifi7"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1e4

    goto/16 :goto_62

    :cond_1e4
    const/16 v15, 0x1f

    goto/16 :goto_38c

    :sswitch_1e8
    const-string v5, "OemPaid"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1f2

    goto/16 :goto_62

    :cond_1f2
    const/16 v15, 0x1e

    goto/16 :goto_38c

    :sswitch_1f6
    const-string v5, "BSSID"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_200

    goto/16 :goto_62

    :cond_200
    const/16 v15, 0x1d

    goto/16 :goto_38c

    :sswitch_204
    const-string v5, "SSID"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_20e

    goto/16 :goto_62

    :cond_20e
    const/16 v15, 0x1c

    goto/16 :goto_38c

    :sswitch_212
    const-string v5, "FQDN"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_21c

    goto/16 :goto_62

    :cond_21c
    const/16 v15, 0x1b

    goto/16 :goto_38c

    :sswitch_220
    const-string v5, "MeteredOverride"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_22a

    goto/16 :goto_62

    :cond_22a
    const/16 v15, 0x1a

    goto/16 :goto_38c

    :sswitch_22e
    const-string v5, "MacRandomizationSetting"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_238

    goto/16 :goto_62

    :cond_238
    const/16 v15, 0x19

    goto/16 :goto_38c

    :sswitch_23c
    const-string v5, "AllowedToUpdateByOtherUsers"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_246

    goto/16 :goto_62

    :cond_246
    const/16 v15, 0x18

    goto/16 :goto_38c

    :sswitch_24a
    const-string v5, "IsLegacyPasspointConfig"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_254

    goto/16 :goto_62

    :cond_254
    const/16 v15, 0x17

    goto/16 :goto_38c

    :sswitch_258
    const-string v5, "AllowedProtocols"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_262

    goto/16 :goto_62

    :cond_262
    const/16 v15, 0x16

    goto/16 :goto_38c

    :sswitch_266
    const-string v5, "NoInternetAccessExpected"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_270

    goto/16 :goto_62

    :cond_270
    const/16 v15, 0x15

    goto/16 :goto_38c

    :sswitch_274
    const-string v5, "RoamingConsortiumOIs"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_27e

    goto/16 :goto_62

    :cond_27e
    const/16 v15, 0x14

    goto/16 :goto_38c

    :sswitch_282
    const-string v5, "AutoJoinEnabled"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_28c

    goto/16 :goto_62

    :cond_28c
    const/16 v15, 0x13

    goto/16 :goto_38c

    :sswitch_290
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_298

    goto/16 :goto_62

    :cond_298
    const/16 v15, 0x12

    goto/16 :goto_38c

    :sswitch_29c
    const-string v5, "CreatorUid"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2a6

    goto/16 :goto_62

    :cond_2a6
    const/16 v15, 0x11

    goto/16 :goto_38c

    :sswitch_2aa
    const-string v5, "LastUpdateName"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2b4

    goto/16 :goto_62

    :cond_2b4
    const/16 v15, 0x10

    goto/16 :goto_38c

    :sswitch_2b8
    const-string v5, "Priority"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2c2

    goto/16 :goto_62

    :cond_2c2
    const/16 v15, 0xf

    goto/16 :goto_38c

    :sswitch_2c6
    const-string v5, "AllowedGroupMgmtCiphers"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2d0

    goto/16 :goto_62

    :cond_2d0
    const/16 v15, 0xe

    goto/16 :goto_38c

    :sswitch_2d4
    const-string v5, "ValidatedInternetAccess"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2de

    goto/16 :goto_62

    :cond_2de
    const/16 v15, 0xd

    goto/16 :goto_38c

    :sswitch_2e2
    const-string v5, "DeletionPriority"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2ec

    goto/16 :goto_62

    :cond_2ec
    const/16 v15, 0xc

    goto/16 :goto_38c

    :sswitch_2f0
    const-string v5, "AllowedAutoJoinInAdvancedProtection"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2fa

    goto/16 :goto_62

    :cond_2fa
    const/16 v15, 0xb

    goto/16 :goto_38c

    :sswitch_2fe
    const-string v5, "LastConnectUid"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_308

    goto/16 :goto_62

    :cond_308
    const/16 v15, 0xa

    goto/16 :goto_38c

    :sswitch_30c
    const-string v5, "SendDhcpHostname"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_316

    goto/16 :goto_62

    :cond_316
    const/16 v15, 0x9

    goto/16 :goto_38c

    :sswitch_31a
    const-string v5, "RandomizedMacAddress"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_324

    goto/16 :goto_62

    :cond_324
    const/16 v15, 0x8

    goto/16 :goto_38c

    :sswitch_328
    const-string v5, "AllowedKeyMgmt"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_332

    goto/16 :goto_62

    :cond_332
    move/from16 v15, v21

    goto :goto_38c

    :sswitch_335
    const-string v5, "MeteredHint"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_33f

    goto/16 :goto_62

    :cond_33f
    const/4 v15, 0x6

    goto :goto_38c

    :sswitch_341
    const-string v5, "Status"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_34b

    goto/16 :goto_62

    :cond_34b
    move/from16 v15, v22

    goto :goto_38c

    :sswitch_34e
    const-string v5, "Shared"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_358

    goto/16 :goto_62

    :cond_358
    move/from16 v15, v23

    goto :goto_38c

    :sswitch_35b
    const-string v5, "IsMostRecentlyConnected"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_365

    goto/16 :goto_62

    :cond_365
    const/4 v15, 0x3

    goto :goto_38c

    :sswitch_367
    const-string v5, "CreatorUserId"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_371

    goto/16 :goto_62

    :cond_371
    move/from16 v15, v25

    goto :goto_38c

    :sswitch_374
    const-string v5, "DefaultGwMacAddress"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_37e

    goto/16 :goto_62

    :cond_37e
    const/4 v15, 0x1

    goto :goto_38c

    :sswitch_380
    const-string v5, "CarrierId"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_38a

    goto/16 :goto_62

    :cond_38a
    move/from16 v15, v17

    :goto_38c
    packed-switch v15, :pswitch_data_856

    .line 1147
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Ignoring unknown value name found: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v6, v28, v17

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3f4

    .line 952
    :pswitch_3a3
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    goto :goto_3f4

    .line 982
    :pswitch_3ac
    check-cast v10, [B

    .line 984
    invoke-static {v10}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v5

    iput-object v5, v4, Landroid/net/wifi/WifiConfiguration;->allowedSuiteBCiphers:Ljava/util/BitSet;

    goto :goto_3f4

    .line 1002
    :pswitch_3b5
    check-cast v10, Ljava/lang/String;

    iput-object v10, v4, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    goto :goto_3f4

    .line 949
    :pswitch_3ba
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    goto :goto_3f4

    .line 943
    :pswitch_3c3
    iget-object v5, v4, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    invoke-static {v10, v5}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->populateWepKeysFromXmlValue(Ljava/lang/Object;[Ljava/lang/String;)V

    goto :goto_3f4

    .line 946
    :pswitch_3c9
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v4, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    goto :goto_3f4

    .line 963
    :pswitch_3d2
    check-cast v10, [B

    .line 964
    invoke-static {v10}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v5

    iput-object v5, v4, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    goto :goto_3f4

    .line 1086
    :pswitch_3db
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    goto :goto_3f4

    .line 1112
    :pswitch_3e4
    move-object v11, v10

    check-cast v11, [B

    move/from16 v7, v18

    move/from16 v8, v19

    move/from16 v9, v20

    move-object/from16 v10, v26

    goto/16 :goto_5d2

    .line 1115
    :pswitch_3f1
    move-object v12, v10

    check-cast v12, [B

    :goto_3f4
    :pswitch_3f4
    move/from16 v7, v18

    move/from16 v8, v19

    move/from16 v9, v20

    move-object/from16 v10, v26

    :goto_3fc
    move-object/from16 v11, v27

    goto/16 :goto_5d2

    .line 1029
    :pswitch_400
    check-cast v10, Ljava/lang/String;

    iput-object v10, v4, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    goto :goto_3f4

    .line 1092
    :pswitch_405
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    goto :goto_3f4

    .line 1032
    :pswitch_40e
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v4, Landroid/net/wifi/WifiConfiguration;->lastUpdateUid:I

    goto :goto_3f4

    .line 1109
    :pswitch_417
    check-cast v10, [B

    invoke-virtual {v4, v10}, Landroid/net/wifi/WifiConfiguration;->setDppConfigurator([B)V

    goto :goto_3f4

    .line 931
    :pswitch_41d
    check-cast v10, Ljava/lang/String;

    move/from16 v7, v18

    move/from16 v8, v19

    move/from16 v9, v20

    goto :goto_3fc

    .line 1055
    :pswitch_426
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v4, Landroid/net/wifi/WifiConfiguration;->persistentMacRandomizationSeed:I

    goto :goto_3f4

    .line 1095
    :pswitch_42f
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    goto :goto_3f4

    .line 1005
    :pswitch_438
    check-cast v10, Ljava/util/HashMap;

    iput-object v10, v4, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    goto :goto_3f4

    .line 1023
    :pswitch_43d
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->useExternalScores:Z

    goto :goto_3f4

    .line 1098
    :pswitch_446
    check-cast v10, Ljava/lang/String;

    .line 1099
    invoke-static {v10}, Landroid/os/ParcelUuid;->fromString(Ljava/lang/String;)Landroid/os/ParcelUuid;

    move-result-object v5

    .line 1098
    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiConfiguration;->setSubscriptionGroup(Landroid/os/ParcelUuid;)V

    goto :goto_3f4

    .line 940
    :pswitch_450
    check-cast v10, Ljava/lang/String;

    iput-object v10, v4, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_3f4

    .line 968
    :pswitch_455
    check-cast v10, [B

    .line 969
    invoke-static {v10}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v5

    iput-object v5, v4, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    goto :goto_3f4

    .line 1077
    :pswitch_45e
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v4, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    goto :goto_3f4

    .line 972
    :pswitch_467
    check-cast v10, [B

    .line 974
    invoke-static {v10}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v5

    iput-object v5, v4, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    goto :goto_3f4

    .line 1106
    :pswitch_470
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiConfiguration;->setRepeaterEnabled(Z)V

    goto/16 :goto_3f4

    .line 1080
    :pswitch_47b
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    goto/16 :goto_3f4

    .line 1102
    :pswitch_485
    check-cast v10, Ljava/util/List;

    .line 1103
    invoke-static {v10}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->covertStringListToMacAddressList(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    .line 1102
    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiConfiguration;->setBssidAllowlist(Ljava/util/List;)V

    goto/16 :goto_3f4

    .line 1065
    :pswitch_490
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v4, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    goto/16 :goto_3f4

    .line 1121
    :pswitch_49a
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiConfiguration;->setWifi7Enabled(Z)V

    goto/16 :goto_3f4

    .line 1083
    :pswitch_4a5
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    goto/16 :goto_3f4

    .line 937
    :pswitch_4af
    check-cast v10, Ljava/lang/String;

    iput-object v10, v4, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    goto/16 :goto_3f4

    .line 934
    :pswitch_4b5
    check-cast v10, Ljava/lang/String;

    iput-object v10, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    goto/16 :goto_3f4

    .line 999
    :pswitch_4bb
    check-cast v10, Ljava/lang/String;

    iput-object v10, v4, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    goto/16 :goto_3f4

    .line 1020
    :pswitch_4c1
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v4, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    goto/16 :goto_3f4

    .line 1051
    :pswitch_4cb
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v4, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    move/from16 v8, v19

    move/from16 v9, v20

    move-object/from16 v10, v26

    move-object/from16 v11, v27

    const/4 v7, 0x1

    goto/16 :goto_5d2

    .line 1041
    :pswitch_4de
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->isLegacyPasspointConfig:Z

    goto/16 :goto_3f4

    .line 959
    :pswitch_4e8
    check-cast v10, [B

    .line 960
    invoke-static {v10}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v5

    iput-object v5, v4, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    goto/16 :goto_3f4

    .line 1014
    :pswitch_4f2
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    goto/16 :goto_3f4

    .line 1044
    :pswitch_4fc
    check-cast v10, [J

    iput-object v10, v4, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    goto/16 :goto_3f4

    .line 1068
    :pswitch_502
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    goto/16 :goto_3f4

    .line 1118
    :pswitch_50c
    move-object v13, v10

    check-cast v13, [B

    goto/16 :goto_3f4

    .line 1026
    :pswitch_511
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v4, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    goto/16 :goto_3f4

    .line 1035
    :pswitch_51b
    check-cast v10, Ljava/lang/String;

    iput-object v10, v4, Landroid/net/wifi/WifiConfiguration;->lastUpdateName:Ljava/lang/String;

    goto/16 :goto_3f4

    .line 1071
    :pswitch_521
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v4, Landroid/net/wifi/WifiConfiguration;->priority:I

    goto/16 :goto_3f4

    .line 977
    :pswitch_52b
    check-cast v10, [B

    .line 979
    invoke-static {v10}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v5

    iput-object v5, v4, Landroid/net/wifi/WifiConfiguration;->allowedGroupManagementCiphers:Ljava/util/BitSet;

    goto/16 :goto_3f4

    .line 1011
    :pswitch_535
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->validatedInternetAccess:Z

    goto/16 :goto_3f4

    .line 1074
    :pswitch_53f
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiConfiguration;->setDeletionPriority(I)V

    goto/16 :goto_3f4

    .line 1141
    :pswitch_54a
    invoke-static {}, Lcom/android/wifi/x/android/security/Flags;->aapmFeatureDisableInsecureWifiAutojoin()Z

    move-result v5

    if-eqz v5, :cond_559

    .line 1142
    check-cast v10, Ljava/lang/Boolean;

    .line 1143
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    .line 1142
    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiConfiguration;->setAutoJoinInAdvancedProtectionModeEnabled(Z)V

    :cond_559
    move/from16 v7, v18

    move/from16 v8, v19

    move-object/from16 v10, v26

    move-object/from16 v11, v27

    const/4 v9, 0x1

    goto/16 :goto_5d2

    .line 1038
    :pswitch_564
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v4, Landroid/net/wifi/WifiConfiguration;->lastConnectUid:I

    goto/16 :goto_3f4

    .line 1058
    :pswitch_56e
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiConfiguration;->setSendDhcpHostnameEnabled(Z)V

    move/from16 v7, v18

    move/from16 v9, v20

    move-object/from16 v10, v26

    move-object/from16 v11, v27

    const/4 v8, 0x1

    goto :goto_5d2

    .line 1047
    :pswitch_581
    check-cast v10, Ljava/lang/String;

    .line 1048
    invoke-static {v10}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v5

    .line 1047
    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiConfiguration;->setRandomizedMacAddress(Landroid/net/MacAddress;)V

    goto/16 :goto_3f4

    .line 955
    :pswitch_58c
    check-cast v10, [B

    .line 956
    invoke-static {v10}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v5

    iput-object v5, v4, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    goto/16 :goto_3f4

    .line 1017
    :pswitch_596
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->meteredHint:Z

    goto/16 :goto_3f4

    .line 990
    :pswitch_5a0
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-nez v5, :cond_5aa

    move/from16 v5, v25

    .line 996
    :cond_5aa
    iput v5, v4, Landroid/net/wifi/WifiConfiguration;->status:I

    goto/16 :goto_3f4

    .line 987
    :pswitch_5ae
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->shared:Z

    goto/16 :goto_3f4

    .line 1089
    :pswitch_5b8
    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->isMostRecentlyConnected:Z

    goto/16 :goto_3f4

    .line 1008
    :pswitch_5c2
    check-cast v10, Ljava/lang/String;

    iput-object v10, v4, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    goto/16 :goto_3f4

    .line 1062
    :pswitch_5c8
    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v4, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    goto/16 :goto_3f4

    :goto_5d2
    move-object/from16 v5, v16

    goto/16 :goto_15

    .line 927
    :cond_5d6
    const-string v0, "Missing value name"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v16

    :cond_5dc
    move-object/from16 v26, v10

    move-object/from16 v27, v11

    .line 1151
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_6cd

    .line 1155
    invoke-virtual {v10}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    sparse-switch v11, :sswitch_data_8d2

    :goto_5f0
    move/from16 v15, v24

    goto :goto_643

    :sswitch_5f3
    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5fa

    goto :goto_5f0

    :cond_5fa
    move/from16 v15, v21

    goto :goto_643

    :sswitch_5fd
    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_604

    goto :goto_5f0

    :cond_604
    const/4 v15, 0x6

    goto :goto_643

    :sswitch_606
    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_60d

    goto :goto_5f0

    :cond_60d
    move/from16 v15, v22

    goto :goto_643

    :sswitch_610
    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_617

    goto :goto_5f0

    :cond_617
    move/from16 v15, v23

    goto :goto_643

    :sswitch_61a
    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_621

    goto :goto_5f0

    :cond_621
    const/4 v15, 0x3

    goto :goto_643

    :sswitch_623
    const-string v5, "VendorDataList"

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_62c

    goto :goto_5f0

    :cond_62c
    move/from16 v15, v25

    goto :goto_643

    :sswitch_62f
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_636

    goto :goto_5f0

    :cond_636
    const/4 v15, 0x1

    goto :goto_643

    :sswitch_638
    const-string v5, "SecurityParamsList"

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_641

    goto :goto_5f0

    :cond_641
    move/from16 v15, v17

    :goto_643
    packed-switch v15, :pswitch_data_8f4

    .line 1207
    const-string v5, "Ignoring unknown tag found: "

    invoke-virtual {v5, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_66c

    :pswitch_650
    if-eqz p2, :cond_65d

    if-eqz v2, :cond_65d

    add-int/lit8 v5, v1, 0x1

    .line 1178
    invoke-static {v0, v5, v2}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->populateWepKeysFromXmlValue(Lorg/xmlpull/v1/XmlPullParser;ILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)[Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    goto :goto_66c

    .line 1175
    :cond_65d
    const-string v0, "Encrypted wepKeys section not expected"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v16

    .line 1189
    :pswitch_663
    invoke-static {v2, v0, v1}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->readEncrytepdBytesFromXml(Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Lorg/xmlpull/v1/XmlPullParser;I)[B

    move-result-object v11

    goto :goto_6c1

    .line 1193
    :pswitch_668
    invoke-static {v2, v0, v1}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->readEncrytepdBytesFromXml(Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Lorg/xmlpull/v1/XmlPullParser;I)[B

    move-result-object v12

    :cond_66c
    :goto_66c
    move-object/from16 v11, v27

    goto :goto_6c1

    .line 1185
    :pswitch_66f
    invoke-static {v2, v0, v1}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->readEncrytepdBytesFromXml(Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Lorg/xmlpull/v1/XmlPullParser;I)[B

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiConfiguration;->setDppConfigurator([B)V

    goto :goto_66c

    :pswitch_677
    if-eqz p2, :cond_6a0

    if-eqz v2, :cond_6a0

    add-int/lit8 v5, v1, 0x1

    .line 1162
    invoke-static {v0, v5}, Lcom/android/server/wifi/util/XmlUtil$EncryptedDataXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/android/server/wifi/util/EncryptedData;

    move-result-object v5

    .line 1163
    invoke-virtual {v2, v5}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->decrypt(Lcom/android/server/wifi/util/EncryptedData;)[B

    move-result-object v6

    if-nez v6, :cond_68d

    .line 1165
    const-string v5, "Decryption of preSharedKey failed"

    invoke-static {v14, v5}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_66c

    .line 1167
    :cond_68d
    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v6}, Ljava/lang/String;-><init>([B)V

    iput-object v7, v4, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 1169
    invoke-virtual {v5}, Lcom/android/server/wifi/util/EncryptedData;->getEncryptedData()[B

    move-result-object v6

    .line 1170
    invoke-virtual {v5}, Lcom/android/server/wifi/util/EncryptedData;->getIv()[B

    move-result-object v5

    .line 1168
    invoke-virtual {v4, v6, v5}, Landroid/net/wifi/WifiConfiguration;->setEncryptedPreSharedKey([B[B)V

    goto :goto_66c

    .line 1158
    :cond_6a0
    const-string v0, "Encrypted preSharedKey section not expected"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v16

    .line 1201
    :pswitch_6a6
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v5

    if-eqz v5, :cond_66c

    add-int/lit8 v5, v1, 0x1

    .line 1203
    invoke-static {v0, v5}, Lcom/android/server/wifi/util/XmlUtil;->-$$Nest$smparseVendorDataListFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;

    move-result-object v5

    .line 1202
    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiConfiguration;->setVendorData(Ljava/util/List;)V

    goto :goto_66c

    .line 1197
    :pswitch_6b6
    invoke-static {v2, v0, v1}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->readEncrytepdBytesFromXml(Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Lorg/xmlpull/v1/XmlPullParser;I)[B

    move-result-object v13

    goto :goto_66c

    :pswitch_6bb
    add-int/lit8 v5, v1, 0x1

    .line 1182
    invoke-static {v0, v5, v4}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->parseSecurityParamsListFromXml(Lorg/xmlpull/v1/XmlPullParser;ILandroid/net/wifi/WifiConfiguration;)V

    goto :goto_66c

    :goto_6c1
    move-object/from16 v5, v16

    move/from16 v7, v18

    move/from16 v8, v19

    move/from16 v9, v20

    move-object/from16 v10, v26

    goto/16 :goto_15

    .line 1153
    :cond_6cd
    const-string v0, "Unexpected null tag found"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v16

    :cond_6d3
    move/from16 v18, v7

    move/from16 v19, v8

    move/from16 v20, v9

    move-object/from16 v26, v10

    move-object/from16 v27, v11

    const/16 v17, 0x0

    move/from16 v0, v17

    if-nez v18, :cond_6e5

    .line 1213
    iput v0, v4, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 1215
    :cond_6e5
    iget v1, v4, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    const/4 v10, 0x1

    if-ne v1, v10, :cond_6ef

    if-nez p4, :cond_6ef

    const/4 v1, 0x3

    .line 1217
    iput v1, v4, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    :cond_6ef
    if-nez v19, :cond_704

    .line 1222
    invoke-virtual {v4, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-nez v1, :cond_700

    const/4 v0, 0x6

    .line 1223
    invoke-virtual {v4, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-nez v1, :cond_700

    const/4 v0, 0x1

    goto :goto_701

    :cond_700
    const/4 v0, 0x0

    .line 1221
    :goto_701
    invoke-virtual {v4, v0}, Landroid/net/wifi/WifiConfiguration;->setSendDhcpHostnameEnabled(Z)V

    .line 1236
    :cond_704
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->convertLegacyFieldsToSecurityParamsIfNeeded()V

    .line 1237
    invoke-static {}, Lcom/android/wifi/x/android/security/Flags;->aapmFeatureDisableInsecureWifiAutojoin()Z

    move-result v0

    if-eqz v0, :cond_757

    if-nez v20, :cond_757

    .line 1239
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_717
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_757

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    const/4 v2, 0x0

    .line 1240
    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v5

    if-nez v5, :cond_73b

    const/4 v10, 0x1

    .line 1241
    invoke-virtual {v1, v10}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-nez v2, :cond_739

    const/4 v2, 0x6

    .line 1242
    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_751

    goto :goto_73d

    :cond_739
    const/4 v2, 0x6

    goto :goto_73d

    :cond_73b
    const/4 v2, 0x6

    const/4 v10, 0x1

    .line 1243
    :goto_73d
    iget v1, v4, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v5, v4, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 1244
    invoke-virtual {v3, v1, v5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isDeviceOwner(ILjava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_751

    iget v1, v4, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v5, v4, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 1246
    invoke-virtual {v3, v1, v5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isProfileOwner(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_753

    :cond_751
    const/4 v1, 0x0

    goto :goto_717

    :cond_753
    const/4 v1, 0x0

    .line 1249
    invoke-virtual {v4, v1}, Landroid/net/wifi/WifiConfiguration;->setAutoJoinInAdvancedProtectionModeEnabled(Z)V

    :cond_757
    move-object/from16 v11, v27

    .line 1256
    invoke-virtual {v4, v11, v12, v13}, Landroid/net/wifi/WifiConfiguration;->setDppConnectionKeys([B[B[B)V

    move-object/from16 v10, v26

    .line 1257
    invoke-static {v10, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_764
    .sparse-switch
        -0x7ebed5ed -> :sswitch_380
        -0x7b87228a -> :sswitch_374
        -0x78d0068e -> :sswitch_367
        -0x74bc55ac -> :sswitch_35b
        -0x6c76677b -> :sswitch_34e
        -0x6bcd43ee -> :sswitch_341
        -0x6ae03f91 -> :sswitch_335
        -0x659a62e8 -> :sswitch_328
        -0x63267708 -> :sswitch_31a
        -0x613d5cf4 -> :sswitch_30c
        -0x5d7e55a4 -> :sswitch_2fe
        -0x511b2a9f -> :sswitch_2f0
        -0x507ea84e -> :sswitch_2e2
        -0x4b9bce6d -> :sswitch_2d4
        -0x45f38a90 -> :sswitch_2c6
        -0x419d223c -> :sswitch_2b8
        -0x40e8edb6 -> :sswitch_2aa
        -0x36f7575c -> :sswitch_29c
        -0x3659a75e -> :sswitch_290
        -0x1f788e98 -> :sswitch_282
        -0x14ada3e1 -> :sswitch_274
        -0xe904ee2 -> :sswitch_266
        -0xaccfbcd -> :sswitch_258
        -0x81b1df2 -> :sswitch_24a
        -0x6c5ac85 -> :sswitch_23c
        -0x5a94f62 -> :sswitch_22e
        -0x30d364c -> :sswitch_220
        0x210a95 -> :sswitch_212
        0x26fb7b -> :sswitch_204
        0x3c90abd -> :sswitch_1f6
        0x58b98a3 -> :sswitch_1e8
        0xdc9bfdf -> :sswitch_1da
        0x1c6b5b38 -> :sswitch_1cc
        0x1ca9012a -> :sswitch_1be
        0x24baacd7 -> :sswitch_1b0
        0x27ae9279 -> :sswitch_1a2
        0x28b290c2 -> :sswitch_194
        0x2a21d5bf -> :sswitch_186
        0x2bece1f1 -> :sswitch_178
        0x2f81ec77 -> :sswitch_16c
        0x31181742 -> :sswitch_15e
        0x3842b913 -> :sswitch_150
        0x3db6df1c -> :sswitch_142
        0x3de35945 -> :sswitch_134
        0x435fe81a -> :sswitch_126
        0x477ee39d -> :sswitch_118
        0x4ca1ec82 -> :sswitch_10c
        0x507cb8b1 -> :sswitch_fe
        0x50bec424 -> :sswitch_f0
        0x580920b7 -> :sswitch_e2
        0x5a70f2e3 -> :sswitch_d7
        0x644bb369 -> :sswitch_cc
        0x6d038c4c -> :sswitch_bf
        0x6e54cb10 -> :sswitch_b2
        0x718ded39 -> :sswitch_a5
        0x74878056 -> :sswitch_9a
        0x752c9045 -> :sswitch_8d
        0x78b6b687 -> :sswitch_80
        0x78c43776 -> :sswitch_73
        0x7fc65a84 -> :sswitch_66
    .end sparse-switch

    :pswitch_data_856
    .packed-switch 0x0
        :pswitch_5c8
        :pswitch_5c2
        :pswitch_3f4
        :pswitch_5b8
        :pswitch_5ae
        :pswitch_5a0
        :pswitch_596
        :pswitch_58c
        :pswitch_581
        :pswitch_56e
        :pswitch_564
        :pswitch_54a
        :pswitch_53f
        :pswitch_535
        :pswitch_52b
        :pswitch_521
        :pswitch_51b
        :pswitch_511
        :pswitch_50c
        :pswitch_502
        :pswitch_4fc
        :pswitch_4f2
        :pswitch_4e8
        :pswitch_4de
        :pswitch_3f4
        :pswitch_4cb
        :pswitch_4c1
        :pswitch_4bb
        :pswitch_4b5
        :pswitch_4af
        :pswitch_4a5
        :pswitch_49a
        :pswitch_490
        :pswitch_485
        :pswitch_47b
        :pswitch_470
        :pswitch_467
        :pswitch_45e
        :pswitch_455
        :pswitch_450
        :pswitch_446
        :pswitch_43d
        :pswitch_438
        :pswitch_42f
        :pswitch_426
        :pswitch_41d
        :pswitch_417
        :pswitch_40e
        :pswitch_405
        :pswitch_400
        :pswitch_3f1
        :pswitch_3e4
        :pswitch_3db
        :pswitch_3d2
        :pswitch_3c9
        :pswitch_3c3
        :pswitch_3ba
        :pswitch_3b5
        :pswitch_3ac
        :pswitch_3a3
    .end packed-switch

    :sswitch_data_8d2
    .sparse-switch
        -0x4d09153c -> :sswitch_638
        -0x3659a75e -> :sswitch_62f
        -0x2d56c310 -> :sswitch_623
        0x2f81ec77 -> :sswitch_61a
        0x4ca1ec82 -> :sswitch_610
        0x5a70f2e3 -> :sswitch_606
        0x644bb369 -> :sswitch_5fd
        0x74878056 -> :sswitch_5f3
    .end sparse-switch

    :pswitch_data_8f4
    .packed-switch 0x0
        :pswitch_6bb
        :pswitch_6b6
        :pswitch_6a6
        :pswitch_677
        :pswitch_66f
        :pswitch_668
        :pswitch_663
        :pswitch_650
    .end packed-switch
.end method

.method private static parseSecurityParamsFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/SecurityParams;
    .registers 10

    const/4 v0, 0x0

    move-object v1, v0

    .line 810
    :goto_2
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v2

    if-nez v2, :cond_cf

    const/4 v2, 0x1

    .line 811
    new-array v3, v2, [Ljava/lang/String;

    .line 812
    invoke-static {p0, v3}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    .line 813
    aget-object v3, v3, v5

    if-eqz v3, :cond_c9

    .line 817
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, -0x1

    sparse-switch v6, :sswitch_data_d0

    goto :goto_61

    :sswitch_20
    const-string v6, "AllowedSuiteBCiphers"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_29

    goto :goto_61

    :cond_29
    const/4 v7, 0x5

    goto :goto_61

    :sswitch_2b
    const-string v6, "SaeIsH2eOnlyMode"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_34

    goto :goto_61

    :cond_34
    const/4 v7, 0x4

    goto :goto_61

    :sswitch_36
    const-string v6, "SecurityType"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3f

    goto :goto_61

    :cond_3f
    const/4 v7, 0x3

    goto :goto_61

    :sswitch_41
    const-string v6, "IsEnabled"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4a

    goto :goto_61

    :cond_4a
    const/4 v7, 0x2

    goto :goto_61

    :sswitch_4c
    const-string v6, "IsAddedByAutoUpgrade"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_55

    goto :goto_61

    :cond_55
    move v7, v2

    goto :goto_61

    :sswitch_57
    const-string v6, "SaeIsPkOnlyMode"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_60

    goto :goto_61

    :cond_60
    move v7, v5

    :goto_61
    const-string v3, "Missing security type."

    packed-switch v7, :pswitch_data_ea

    goto :goto_2

    :pswitch_67
    if-eqz v1, :cond_7b

    .line 846
    check-cast v4, [B

    .line 847
    invoke-static {v4}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v3

    .line 849
    invoke-virtual {v3, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v4

    .line 850
    invoke-virtual {v3, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    .line 848
    invoke-virtual {v1, v4, v2}, Landroid/net/wifi/SecurityParams;->enableSuiteBCiphers(ZZ)V

    goto :goto_2

    .line 844
    :cond_7b
    invoke-static {v3}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v0

    :pswitch_7f
    if-eqz v1, :cond_8c

    .line 828
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->enableSaeH2eOnlyMode(Z)V

    goto/16 :goto_2

    .line 826
    :cond_8c
    invoke-static {v3}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v0

    .line 819
    :pswitch_90
    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v1

    goto/16 :goto_2

    .line 822
    :pswitch_9c
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->setEnabled(Z)V

    goto/16 :goto_2

    :pswitch_a7
    if-eqz v1, :cond_b4

    .line 840
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->setIsAddedByAutoUpgrade(Z)V

    goto/16 :goto_2

    .line 838
    :cond_b4
    invoke-static {v3}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v0

    :pswitch_b8
    if-eqz v1, :cond_c5

    .line 834
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->enableSaePkOnlyMode(Z)V

    goto/16 :goto_2

    .line 832
    :cond_c5
    invoke-static {v3}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v0

    .line 815
    :cond_c9
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v0

    :cond_cf
    return-object v1

    :sswitch_data_d0
    .sparse-switch
        -0x42abe755 -> :sswitch_57
        -0x354599a0 -> :sswitch_4c
        -0xb0d0d69 -> :sswitch_41
        0x39f82eba -> :sswitch_36
        0x61468769 -> :sswitch_2b
        0x78c43776 -> :sswitch_20
    .end sparse-switch

    :pswitch_data_ea
    .packed-switch 0x0
        :pswitch_b8
        :pswitch_a7
        :pswitch_9c
        :pswitch_90
        :pswitch_7f
        :pswitch_67
    .end packed-switch
.end method

.method private static parseSecurityParamsListFromXml(Lorg/xmlpull/v1/XmlPullParser;ILandroid/net/wifi/WifiConfiguration;)V
    .registers 6

    .line 874
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 875
    :cond_5
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_27

    .line 876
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

    .line 878
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->parseSecurityParamsFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/SecurityParams;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 880
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 885
    :cond_27
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_30

    .line 886
    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Ljava/util/List;)V

    :cond_30
    return-void
.end method

.method private static populateWepKeysFromXmlValue(Ljava/lang/Object;[Ljava/lang/String;)V
    .registers 4

    .line 767
    check-cast p0, [Ljava/lang/String;

    if-nez p0, :cond_5

    goto :goto_20

    .line 771
    :cond_5
    array-length v0, p0

    array-length v1, p1

    if-ne v0, v1, :cond_21

    const/4 v0, 0x0

    .line 775
    :goto_a
    array-length v1, p1

    if-ge v0, v1, :cond_20

    .line 776
    aget-object v1, p0, v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_19

    const/4 v1, 0x0

    .line 777
    aput-object v1, p1, v0

    goto :goto_1d

    .line 779
    :cond_19
    aget-object v1, p0, v0

    aput-object v1, p1, v0

    :goto_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_20
    :goto_20
    return-void

    .line 772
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

.method private static populateWepKeysFromXmlValue(Lorg/xmlpull/v1/XmlPullParser;ILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)[Ljava/lang/String;
    .registers 8

    .line 787
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 789
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil$EncryptedDataXmlUtil;->parseListFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;

    move-result-object p0

    .line 790
    new-instance p1, Lcom/android/server/wifi/util/EncryptedData;

    const/4 v1, 0x0

    new-array v2, v1, [B

    new-array v3, v1, [B

    invoke-direct {p1, v2, v3}, Lcom/android/server/wifi/util/EncryptedData;-><init>([B[B)V

    .line 791
    :goto_13
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_4b

    .line 792
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/util/EncryptedData;

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/util/EncryptedData;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 793
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_48

    .line 796
    :cond_2a
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/util/EncryptedData;

    invoke-virtual {p2, v2}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->decrypt(Lcom/android/server/wifi/util/EncryptedData;)[B

    move-result-object v2

    if-nez v2, :cond_3e

    .line 798
    const-string v2, "WifiXmlUtil"

    const-string v3, "Decryption of passphraseBytes failed"

    invoke-static {v2, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_48

    .line 800
    :cond_3e
    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_48
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 803
    :cond_4b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_5e

    .line 804
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    .line 803
    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0

    :cond_5e
    return-object v3
.end method

.method private static readEncrytepdBytesFromXml(Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Lorg/xmlpull/v1/XmlPullParser;I)[B
    .registers 3

    if-eqz p0, :cond_d

    add-int/lit8 p2, p2, 0x1

    .line 866
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil$EncryptedDataXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/android/server/wifi/util/EncryptedData;

    move-result-object p1

    .line 867
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->decrypt(Lcom/android/server/wifi/util/EncryptedData;)[B

    move-result-object p0

    return-object p0

    .line 862
    :cond_d
    const-string p0, "Encrypted preSharedKey section not expected"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static writeCommonElementsToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    .line 591
    const-string v0, "ConfigKey"

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 592
    const-string v0, "SSID"

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 593
    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writePreSharedKeyToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 594
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writeWepKeysToXml(Lorg/xmlpull/v1/XmlSerializer;[Ljava/lang/String;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 595
    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "WEPTxKeyIndex"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 596
    iget-boolean p2, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-string v0, "HiddenSSID"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 597
    iget-boolean p2, p1, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-string v0, "RequirePMF"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 598
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 600
    invoke-virtual {p2}, Ljava/util/BitSet;->toByteArray()[B

    move-result-object p2

    .line 598
    const-string v0, "AllowedKeyMgmt"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 601
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    .line 603
    invoke-virtual {p2}, Ljava/util/BitSet;->toByteArray()[B

    move-result-object p2

    .line 601
    const-string v0, "AllowedProtocols"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 604
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    .line 606
    invoke-virtual {p2}, Ljava/util/BitSet;->toByteArray()[B

    move-result-object p2

    .line 604
    const-string v0, "AllowedAuthAlgos"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 607
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    .line 609
    invoke-virtual {p2}, Ljava/util/BitSet;->toByteArray()[B

    move-result-object p2

    .line 607
    const-string v0, "AllowedGroupCiphers"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 610
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    .line 612
    invoke-virtual {p2}, Ljava/util/BitSet;->toByteArray()[B

    move-result-object p2

    .line 610
    const-string v0, "AllowedPairwiseCiphers"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 613
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->allowedGroupManagementCiphers:Ljava/util/BitSet;

    .line 615
    invoke-virtual {p2}, Ljava/util/BitSet;->toByteArray()[B

    move-result-object p2

    .line 613
    const-string v0, "AllowedGroupMgmtCiphers"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 616
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->allowedSuiteBCiphers:Ljava/util/BitSet;

    .line 618
    invoke-virtual {p2}, Ljava/util/BitSet;->toByteArray()[B

    move-result-object p2

    .line 616
    const-string v0, "AllowedSuiteBCiphers"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 619
    iget-boolean p2, p1, Landroid/net/wifi/WifiConfiguration;->shared:Z

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-string v0, "Shared"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 620
    iget-boolean p2, p1, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-string v0, "AutoJoinEnabled"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 621
    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->priority:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "Priority"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 624
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDeletionPriority()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 622
    const-string v0, "DeletionPriority"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 625
    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    .line 627
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 625
    const-string v0, "NumRebootsSinceLastUse"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 629
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isRepeaterEnabled()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 628
    const-string v0, "RepeaterEnabled"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 630
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isWifi7Enabled()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-string v0, "EnableWifi7"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 637
    invoke-static {}, Lcom/android/wifi/x/android/security/Flags;->aapmFeatureDisableInsecureWifiAutojoin()Z

    move-result p2

    if-eqz p2, :cond_ec

    .line 640
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isAutoJoinInAdvancedProtectionModeEnabled()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 638
    const-string v0, "AllowedAutoJoinInAdvancedProtection"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 642
    :cond_ec
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writeSecurityParamsListToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;)V

    .line 644
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isSendDhcpHostnameEnabled()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 643
    const-string p2, "SendDhcpHostname"

    invoke-static {p0, p2, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static writeDppConfigurationToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    .line 567
    const-string v0, "DppPrivateEcKey"

    .line 568
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppPrivateEcKey()[B

    move-result-object v1

    .line 567
    invoke-static {p0, p2, v0, v1}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writeEncryptedBytesToXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Ljava/lang/String;[B)V

    .line 569
    const-string v0, "DppConnector"

    .line 570
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppConnector()[B

    move-result-object v1

    .line 569
    invoke-static {p0, p2, v0, v1}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writeEncryptedBytesToXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Ljava/lang/String;[B)V

    .line 571
    const-string v0, "DppCSignKey"

    .line 572
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppCSignKey()[B

    move-result-object v1

    .line 571
    invoke-static {p0, p2, v0, v1}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writeEncryptedBytesToXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Ljava/lang/String;[B)V

    .line 573
    const-string v0, "DppNetAccessKey"

    .line 574
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppNetAccessKey()[B

    move-result-object p1

    .line 573
    invoke-static {p0, p2, v0, p1}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writeEncryptedBytesToXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Ljava/lang/String;[B)V

    return-void
.end method

.method private static writeEncryptedBytesToXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Ljava/lang/String;[B)V
    .registers 6

    if-eqz p1, :cond_26

    .line 542
    invoke-virtual {p1, p3}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->encrypt([B)Lcom/android/server/wifi/util/EncryptedData;

    move-result-object p1

    if-nez p1, :cond_27

    if-eqz p3, :cond_27

    .line 543
    array-length v0, p3

    if-eqz v0, :cond_27

    .line 545
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Encryption of "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " failed"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiXmlUtil"

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    :cond_26
    const/4 p1, 0x0

    :cond_27
    :goto_27
    if-eqz p1, :cond_33

    .line 549
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 550
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil$EncryptedDataXmlUtil;->writeToXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/EncryptedData;)V

    .line 551
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void

    .line 553
    :cond_33
    invoke-static {p0, p2, p3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static writePreSharedKeyToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    if-eqz p2, :cond_34

    .line 482
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    if-eqz v0, :cond_34

    .line 483
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->hasEncryptedPreSharedKey()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->hasPreSharedKeyChanged()Z

    move-result v0

    if-nez v0, :cond_20

    .line 484
    new-instance p2, Lcom/android/server/wifi/util/EncryptedData;

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getEncryptedPreSharedKey()[B

    move-result-object v0

    .line 485
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getEncryptedPreSharedKeyIv()[B

    move-result-object v1

    invoke-direct {p2, v0, v1}, Lcom/android/server/wifi/util/EncryptedData;-><init>([B[B)V

    goto :goto_35

    .line 487
    :cond_20
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->encrypt([B)Lcom/android/server/wifi/util/EncryptedData;

    move-result-object p2

    if-nez p2, :cond_35

    .line 490
    const-string v0, "WifiXmlUtil"

    const-string v1, "Encryption of preSharedKey failed"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_35

    :cond_34
    const/4 p2, 0x0

    .line 494
    :cond_35
    :goto_35
    const-string v0, "PreSharedKey"

    if-eqz p2, :cond_52

    .line 495
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 496
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil$EncryptedDataXmlUtil;->writeToXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/EncryptedData;)V

    .line 497
    invoke-virtual {p2}, Lcom/android/server/wifi/util/EncryptedData;->getEncryptedData()[B

    move-result-object v1

    .line 498
    invoke-virtual {p2}, Lcom/android/server/wifi/util/EncryptedData;->getIv()[B

    move-result-object p2

    .line 497
    invoke-virtual {p1, v1, p2}, Landroid/net/wifi/WifiConfiguration;->setEncryptedPreSharedKey([B[B)V

    const/4 p2, 0x0

    .line 499
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiConfiguration;->setHasPreSharedKeyChanged(Z)V

    .line 500
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void

    .line 502
    :cond_52
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static writeSecurityParamsListToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;)V
    .registers 7

    .line 509
    const-string v0, "SecurityParamsList"

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 510
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_70

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 511
    const-string v2, "SecurityParams"

    invoke-static {p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 514
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 512
    const-string v4, "SecurityType"

    invoke-static {p0, v4, v3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 517
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 515
    const-string v4, "IsEnabled"

    invoke-static {p0, v4, v3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 520
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isSaeH2eOnlyMode()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 518
    const-string v4, "SaeIsH2eOnlyMode"

    invoke-static {p0, v4, v3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 523
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isSaePkOnlyMode()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 521
    const-string v4, "SaeIsPkOnlyMode"

    invoke-static {p0, v4, v3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 526
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 524
    const-string v4, "IsAddedByAutoUpgrade"

    invoke-static {p0, v4, v3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 529
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedSuiteBCiphers()Ljava/util/BitSet;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/BitSet;->toByteArray()[B

    move-result-object v1

    .line 527
    const-string v3, "AllowedSuiteBCiphers"

    invoke-static {p0, v3, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 530
    invoke-static {p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    goto :goto_d

    .line 533
    :cond_70
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method public static writeToXmlForBackup(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    const/4 v0, 0x0

    .line 657
    invoke-static {p0, p1, v0}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writeCommonElementsToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 658
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "MeteredOverride"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static writeToXmlForConfigStore(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    .line 673
    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writeCommonElementsToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 674
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "Trusted"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 675
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "IsRestricted"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 676
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "OemPaid"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 677
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "OemPrivate"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 678
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    .line 679
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 678
    const-string v1, "CarrierMerged"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 680
    const-string v0, "BSSID"

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 681
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->status:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "Status"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 682
    const-string v0, "FQDN"

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 683
    const-string v0, "ProviderFriendlyName"

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 685
    const-string v0, "LinkedNetworksList"

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 687
    const-string v0, "DefaultGwMacAddress"

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 689
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->validatedInternetAccess:Z

    .line 690
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 689
    const-string v1, "ValidatedInternetAccess"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 691
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    .line 693
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 691
    const-string v1, "NoInternetAccessExpected"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 694
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->meteredHint:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "MeteredHint"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 695
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "MeteredOverride"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 696
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->useExternalScores:Z

    .line 697
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 696
    const-string v1, "UseExternalScores"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 698
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "CreatorUid"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 699
    const-string v0, "CreatorName"

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 700
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->lastUpdateUid:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "LastUpdateUid"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 701
    const-string v0, "LastUpdateName"

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->lastUpdateName:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 702
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->lastConnectUid:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "LastConnectUid"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 703
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->isLegacyPasspointConfig:Z

    .line 705
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 703
    const-string v1, "IsLegacyPasspointConfig"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 706
    const-string v0, "RoamingConsortiumOIs"

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 709
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 708
    const-string v1, "RandomizedMacAddress"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 710
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 711
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 710
    const-string v1, "MacRandomizationSetting"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 712
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "CarrierId"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 713
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->isMostRecentlyConnected:Z

    .line 714
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 713
    const-string v1, "IsMostRecentlyConnected"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 715
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "SubscriptionId"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 716
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v0

    if-eqz v0, :cond_12c

    .line 718
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 717
    const-string v1, "SubscriptionGroup"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 720
    :cond_12c
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getBssidAllowlistInternal()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_13f

    .line 723
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getBssidAllowlistInternal()Ljava/util/List;

    move-result-object v0

    .line 722
    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->covertMacAddressListToStringList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 721
    const-string v1, "bssidAllowList"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 725
    :cond_13f
    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writeDppConfigurationToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 726
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p2

    if-eqz p2, :cond_14f

    .line 727
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getVendorData()Ljava/util/List;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil;->-$$Nest$smwriteVendorDataListToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V

    .line 729
    :cond_14f
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->persistentMacRandomizationSeed:I

    .line 730
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 729
    const-string p2, "PersistentMacRandomizationSeed"

    invoke-static {p0, p2, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static writeWepKeysToXml(Lorg/xmlpull/v1/XmlSerializer;[Ljava/lang/String;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 12

    const/4 v0, 0x0

    if-nez p1, :cond_5

    move v1, v0

    goto :goto_6

    .line 430
    :cond_5
    array-length v1, p1

    .line 431
    :goto_6
    new-array v2, v1, [Ljava/lang/String;

    move v3, v0

    move v4, v3

    :goto_a
    if-ge v3, v1, :cond_1e

    .line 434
    aget-object v5, p1, v3

    if-nez v5, :cond_18

    .line 435
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5}, Ljava/lang/String;-><init>()V

    aput-object v5, v2, v3

    goto :goto_1b

    .line 437
    :cond_18
    aput-object v5, v2, v3

    const/4 v4, 0x1

    :goto_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 441
    :cond_1e
    const-string v3, "WEPKeys"

    if-nez v4, :cond_27

    const/4 p1, 0x0

    .line 442
    invoke-static {p0, v3, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_27
    if-nez p2, :cond_2d

    .line 446
    invoke-static {p0, v3, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 449
    :cond_2d
    new-array v4, v1, [Lcom/android/server/wifi/util/EncryptedData;

    move v5, v0

    :goto_30
    if-ge v5, v1, :cond_5c

    .line 451
    aget-object v6, p1, v5

    if-nez v6, :cond_42

    .line 452
    new-instance v6, Lcom/android/server/wifi/util/EncryptedData;

    new-array v7, v0, [B

    new-array v8, v0, [B

    invoke-direct {v6, v7, v8}, Lcom/android/server/wifi/util/EncryptedData;-><init>([B[B)V

    aput-object v6, v4, v5

    goto :goto_59

    .line 454
    :cond_42
    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-virtual {p2, v6}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;->encrypt([B)Lcom/android/server/wifi/util/EncryptedData;

    move-result-object v6

    aput-object v6, v4, v5

    if-nez v6, :cond_59

    .line 457
    const-string p1, "WifiXmlUtil"

    const-string p2, "Encryption of WEP keys failed"

    invoke-static {p1, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    invoke-static {p0, v3, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_59
    :goto_59
    add-int/lit8 v5, v5, 0x1

    goto :goto_30

    .line 464
    :cond_5c
    invoke-static {p0, v3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    :goto_5f
    if-ge v0, v1, :cond_69

    .line 466
    aget-object p1, v4, v0

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil$EncryptedDataXmlUtil;->writeToXml(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/EncryptedData;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_5f

    .line 468
    :cond_69
    invoke-static {p0, v3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method
