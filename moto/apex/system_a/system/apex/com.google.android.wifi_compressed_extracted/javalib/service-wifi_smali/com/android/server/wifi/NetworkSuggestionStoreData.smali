.class public Lcom/android/server/wifi/NetworkSuggestionStoreData;
.super Ljava/lang/Object;
.source "NetworkSuggestionStoreData.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field private final mDataSource:Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V
    .registers 3

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    iput-object p1, p0, Lcom/android/server/wifi/NetworkSuggestionStoreData;->mDataSource:Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;

    .line 118
    iput-object p2, p0, Lcom/android/server/wifi/NetworkSuggestionStoreData;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    return-void
.end method

.method private parseNetworkSuggestion(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;
    .registers 33

    move-object/from16 v0, p1

    move/from16 v6, p3

    move-object/from16 v7, p5

    const/4 v8, 0x0

    const/4 v10, 0x1

    const/4 v11, -0x1

    move-object v1, v8

    move-object v13, v1

    move-object v14, v13

    move-object v15, v14

    move v3, v10

    move/from16 v19, v3

    move v12, v11

    const/4 v2, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    .line 392
    :goto_1a
    invoke-static/range {p1 .. p2}, Lcom/android/server/wifi/util/XmlUtil;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v4

    if-eqz v4, :cond_1bc

    .line 393
    const-string v4, "name"

    invoke-interface {v0, v8, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    move-object/from16 v22, v8

    const-string v8, "NetworkSuggestionStoreData"

    if-eqz v4, :cond_109

    .line 395
    new-array v4, v10, [Ljava/lang/String;

    .line 396
    invoke-static {v0, v4}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    const/16 v24, 0x0

    .line 397
    aget-object v9, v4, v24

    invoke-virtual {v9}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v9}, Ljava/lang/String;->hashCode()I

    move-result v25

    sparse-switch v25, :sswitch_data_1f6

    :goto_41
    move v5, v11

    goto/16 :goto_a6

    :sswitch_44
    const-string v5, "PriorityGroup"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4d

    goto :goto_41

    :cond_4d
    const/16 v5, 0x8

    goto :goto_a6

    :sswitch_50
    const-string v5, "SuggestorUid"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_59

    goto :goto_41

    :cond_59
    const/4 v5, 0x7

    goto :goto_a6

    :sswitch_5b
    const-string v5, "AutoJoinEnabled"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_64

    goto :goto_41

    :cond_64
    const/4 v5, 0x6

    goto :goto_a6

    :sswitch_66
    const-string v5, "InitializedAutoJoinEnabled"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6f

    goto :goto_41

    :cond_6f
    const/4 v5, 0x5

    goto :goto_a6

    :sswitch_71
    const-string v5, "ConnectChoice"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7a

    goto :goto_41

    :cond_7a
    const/4 v5, 0x4

    goto :goto_a6

    :sswitch_7c
    const-string v10, "IsAppInteractionRequired"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_a6

    goto :goto_41

    :sswitch_85
    const-string v5, "IsUserAllowedToManuallyConnect"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8e

    goto :goto_41

    :cond_8e
    const/4 v5, 0x2

    goto :goto_a6

    :sswitch_90
    const-string v5, "ConnectChoiceRssi"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_99

    goto :goto_41

    :cond_99
    const/4 v5, 0x1

    goto :goto_a6

    :sswitch_9b
    const-string v5, "IsUserInteractionRequired"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a4

    goto :goto_41

    :cond_a4
    move/from16 v5, v24

    :cond_a6
    :goto_a6
    packed-switch v5, :pswitch_data_21c

    .line 427
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "Ignoring unknown value name found: "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v4, v4, v24

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_104

    .line 418
    :pswitch_bd
    check-cast v23, Ljava/lang/Integer;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move/from16 v20, v4

    goto :goto_104

    .line 415
    :pswitch_c6
    check-cast v23, Ljava/lang/Integer;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move v12, v4

    goto :goto_104

    .line 411
    :pswitch_ce
    check-cast v23, Ljava/lang/Boolean;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_104

    .line 408
    :pswitch_d5
    check-cast v23, Ljava/lang/Boolean;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    move/from16 v19, v4

    goto :goto_104

    .line 421
    :pswitch_de
    check-cast v23, Ljava/lang/String;

    move-object/from16 v14, v23

    goto :goto_104

    .line 399
    :pswitch_e3
    check-cast v23, Ljava/lang/Boolean;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    move/from16 v16, v4

    goto :goto_104

    .line 405
    :pswitch_ec
    check-cast v23, Ljava/lang/Boolean;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    move/from16 v18, v4

    goto :goto_104

    .line 424
    :pswitch_f5
    check-cast v23, Ljava/lang/Integer;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_104

    .line 402
    :pswitch_fc
    check-cast v23, Ljava/lang/Boolean;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    move/from16 v17, v4

    :goto_104
    move-object/from16 v8, v22

    const/4 v10, 0x1

    goto/16 :goto_1a

    :cond_109
    const/16 v24, 0x0

    .line 431
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1b6

    .line 436
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_232

    :goto_11b
    move/from16 v21, v11

    goto :goto_141

    :sswitch_11e
    const-string v9, "PasspointConfiguration"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_127

    goto :goto_11b

    :cond_127
    const/16 v21, 0x2

    goto :goto_141

    :sswitch_12a
    const-string v9, "WifiEnterpriseConfiguration"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_133

    goto :goto_11b

    :cond_133
    const/16 v21, 0x1

    goto :goto_141

    :sswitch_136
    const-string v9, "WifiConfiguration"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_13f

    goto :goto_11b

    :cond_13f
    move/from16 v21, v24

    :goto_141
    packed-switch v21, :pswitch_data_240

    .line 466
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Ignoring unknown tag under NetworkSuggestion: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 467
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 466
    invoke-static {v8, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v10, p0

    move v9, v2

    move v8, v3

    goto :goto_1aa

    :pswitch_15e
    if-nez v15, :cond_16c

    add-int/lit8 v4, p2, 0x1

    .line 463
    invoke-static {v0, v4}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializePasspointConfiguration(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v4

    move-object/from16 v10, p0

    move v9, v2

    move v8, v3

    move-object v15, v4

    goto :goto_1aa

    .line 459
    :cond_16c
    const-string v0, "Detected duplicate tag for: PasspointConfiguration"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v22

    :pswitch_172
    if-nez v13, :cond_189

    add-int/lit8 v4, p2, 0x1

    if-lt v6, v5, :cond_17c

    const/4 v5, 0x1

    :goto_179
    move-object/from16 v8, p4

    goto :goto_17f

    :cond_17c
    move/from16 v5, v24

    goto :goto_179

    .line 452
    :goto_17f
    invoke-static {v0, v4, v5, v8}, Lcom/android/server/wifi/util/XmlUtil$WifiEnterpriseConfigXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;IZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Landroid/net/wifi/WifiEnterpriseConfig;

    move-result-object v4

    move-object/from16 v10, p0

    move v9, v2

    move v8, v3

    move-object v13, v4

    goto :goto_1aa

    .line 449
    :cond_189
    const-string v0, "Detected duplicate tag for: WifiEnterpriseConfiguration"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v22

    :pswitch_18f
    move-object/from16 v8, p4

    if-nez v1, :cond_1b0

    add-int/lit8 v1, p2, 0x1

    move v9, v2

    if-lt v6, v5, :cond_19a

    const/4 v2, 0x1

    goto :goto_19c

    :cond_19a
    move/from16 v2, v24

    :goto_19c
    const/4 v4, 0x1

    move-object/from16 v10, p0

    .line 442
    iget-object v5, v10, Lcom/android/server/wifi/NetworkSuggestionStoreData;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object/from16 v26, v8

    move v8, v3

    move-object/from16 v3, v26

    invoke-static/range {v0 .. v5}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;IZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;ZLcom/android/server/wifi/util/WifiPermissionsUtil;)Landroid/util/Pair;

    move-result-object v1

    :goto_1aa
    move-object/from16 v0, p1

    move v3, v8

    move v2, v9

    goto/16 :goto_104

    .line 439
    :cond_1b0
    const-string v0, "Detected duplicate tag for: WifiConfiguration"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v22

    .line 433
    :cond_1b6
    const-string v0, "Unexpected null under NetworkSuggestion"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v22

    :cond_1bc
    move v9, v2

    move-object/from16 v22, v8

    move v8, v3

    if-eqz v1, :cond_1f0

    .line 472
    iget-object v0, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v0, :cond_1f0

    .line 478
    invoke-virtual {v7, v12}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->setUid(I)V

    .line 479
    iget-object v0, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Landroid/net/wifi/WifiConfiguration;

    if-eqz v15, :cond_1d6

    .line 481
    invoke-virtual {v15}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration;->setPasspointUniqueId(Ljava/lang/String;)V

    :cond_1d6
    if-eqz v13, :cond_1da

    .line 484
    iput-object v13, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 486
    :cond_1da
    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->addUpgradableSecurityTypeIfNecessary(Landroid/net/wifi/WifiConfiguration;)Z

    .line 487
    new-instance v13, Landroid/net/wifi/WifiNetworkSuggestion;

    move-object/from16 v26, v14

    move-object v14, v0

    move-object/from16 v0, v26

    invoke-direct/range {v13 .. v20}, Landroid/net/wifi/WifiNetworkSuggestion;-><init>(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/hotspot2/PasspointConfiguration;ZZZZI)V

    .line 488
    invoke-static {v13, v7, v8}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->fromWns(Landroid/net/wifi/WifiNetworkSuggestion;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;Z)Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    move-result-object v1

    .line 492
    iput-object v0, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoice:Ljava/lang/String;

    .line 493
    iput v9, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoiceRssi:I

    return-object v1

    .line 473
    :cond_1f0
    const-string v0, "XML parsing of wifi configuration failed"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v22

    :sswitch_data_1f6
    .sparse-switch
        -0x5165dea4 -> :sswitch_9b
        -0x49f55dfe -> :sswitch_90
        -0x3aef5dd7 -> :sswitch_85
        -0x346ce226 -> :sswitch_7c
        -0x3031e4f5 -> :sswitch_71
        -0x2d259bcc -> :sswitch_66
        -0x1f788e98 -> :sswitch_5b
        0x7ba4689 -> :sswitch_50
        0x6073231b -> :sswitch_44
    .end sparse-switch

    :pswitch_data_21c
    .packed-switch 0x0
        :pswitch_fc
        :pswitch_f5
        :pswitch_ec
        :pswitch_e3
        :pswitch_de
        :pswitch_d5
        :pswitch_ce
        :pswitch_c6
        :pswitch_bd
    .end packed-switch

    :sswitch_data_232
    .sparse-switch
        0x2c51fc1 -> :sswitch_136
        0x4c9ea020 -> :sswitch_12a
        0x56e46737 -> :sswitch_11e
    .end sparse-switch

    :pswitch_data_240
    .packed-switch 0x0
        :pswitch_18f
        :pswitch_172
        :pswitch_15e
    .end packed-switch
.end method

.method private parseNetworkSuggestionsMap(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Ljava/util/Map;
    .registers 22

    move-object/from16 v2, p1

    move/from16 v7, p2

    .line 273
    const-string v8, "NetworkSuggestionStoreData"

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 274
    :goto_b
    const-string v0, "NetworkSuggestionPerApp"

    invoke-static {v2, v0, v7}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithNameOrEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_156

    const/4 v0, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    move v12, v0

    move v13, v12

    move v3, v10

    move-object v1, v11

    move-object v14, v1

    move-object v15, v14

    :goto_1c
    add-int/lit8 v4, v7, 0x1

    .line 287
    :try_start_1e
    invoke-static {v2, v4}, Lcom/android/server/wifi/util/XmlUtil;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v4
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_22} :catch_54

    const-string v5, "XML parsing of PerAppInfo failed"

    if-eqz v4, :cond_134

    .line 288
    :try_start_26
    const-string v4, "name"

    invoke-interface {v2, v11, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_c2

    const/4 v4, 0x1

    .line 290
    new-array v4, v4, [Ljava/lang/String;

    .line 291
    invoke-static {v2, v4}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 292
    aget-object v6, v4, v10

    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    move-result v16

    sparse-switch v16, :sswitch_data_158

    move/from16 v16, v10

    goto/16 :goto_a8

    :sswitch_42
    move/from16 v16, v10

    const-string v10, "SuggestorHasUserApproved"

    invoke-virtual {v6, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a8

    .line 300
    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto/16 :goto_be

    :catch_54
    move-exception v0

    goto/16 :goto_150

    :sswitch_57
    move/from16 v16, v10

    .line 292
    const-string v10, "SuggestorCarrierId"

    invoke-virtual {v6, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a8

    .line 309
    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move v13, v4

    goto :goto_be

    :sswitch_69
    move/from16 v16, v10

    .line 292
    const-string v10, "SuggestorUid"

    invoke-virtual {v6, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a8

    .line 306
    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_be

    :sswitch_7a
    move/from16 v16, v10

    .line 292
    const-string v10, "SuggestorFeatureId"

    invoke-virtual {v6, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a8

    .line 297
    check-cast v5, Ljava/lang/String;

    move-object v15, v5

    goto :goto_be

    :sswitch_88
    move/from16 v16, v10

    .line 292
    const-string v10, "SuggestorPackageName"

    invoke-virtual {v6, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a8

    .line 294
    check-cast v5, Ljava/lang/String;

    move-object v14, v5

    goto :goto_be

    :sswitch_96
    move/from16 v16, v10

    .line 292
    const-string v10, "SuggestorMaxSize"

    invoke-virtual {v6, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a8

    .line 303
    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move v12, v4

    goto :goto_be

    .line 312
    :cond_a8
    :goto_a8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Ignoring unknown value name found: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v4, v16

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_be
    move/from16 v10, v16

    goto/16 :goto_1c

    :cond_c2
    move/from16 v16, v10

    .line 316
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_12c

    if-nez v1, :cond_d9

    if-eqz v14, :cond_db

    .line 328
    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    invoke-direct {v1, v0, v14, v15}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 329
    iput-boolean v3, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    .line 330
    iput v12, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->maxSize:I

    .line 331
    iput v13, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    :cond_d9
    move-object v6, v1

    goto :goto_e1

    .line 325
    :cond_db
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    invoke-direct {v0, v5}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 333
    :goto_e1
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const v5, 0x198adeb2

    if-eq v1, v5, :cond_ec

    :cond_ea
    move v10, v3

    goto :goto_10f

    :cond_ec
    const-string v1, "NetworkSuggestion"

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ea

    move v10, v3

    add-int/lit8 v3, v7, 0x2

    move-object/from16 v1, p0

    move/from16 v4, p3

    move-object/from16 v5, p4

    .line 335
    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/NetworkSuggestionStoreData;->parseNetworkSuggestion(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    move-result-object v3

    .line 337
    iget-object v1, v6, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_127

    .line 340
    :goto_10f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ignoring unknown tag under NetworkSuggestionPerApp: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 342
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 340
    invoke-static {v8, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_127
    move-object/from16 v2, p1

    move-object v1, v6

    move v3, v10

    goto :goto_be

    .line 318
    :cond_12c
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Unexpected null under NetworkSuggestionPerApp"

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_134
    move v10, v3

    if-nez v1, :cond_149

    if-eqz v14, :cond_143

    .line 353
    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    invoke-direct {v1, v0, v14, v15}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 354
    iput-boolean v10, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    .line 355
    iput v12, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->maxSize:I

    goto :goto_149

    .line 350
    :cond_143
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    invoke-direct {v0, v5}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 358
    :cond_149
    :goto_149
    invoke-interface {v9, v14, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_14c
    .catch Ljava/lang/RuntimeException; {:try_start_26 .. :try_end_14c} :catch_54

    :goto_14c
    move-object/from16 v2, p1

    goto/16 :goto_b

    .line 361
    :goto_150
    const-string v1, "Failed to parse network suggestion. Skipping..."

    invoke-static {v8, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_14c

    :cond_156
    return-object v9

    nop

    :sswitch_data_158
    .sparse-switch
        -0x36e59ac2 -> :sswitch_96
        -0x368236d6 -> :sswitch_88
        -0x9fe2dd6 -> :sswitch_7a
        0x7ba4689 -> :sswitch_69
        0x18e13dac -> :sswitch_57
        0x35e58015 -> :sswitch_42
    .end sparse-switch
.end method

.method private serializeExtNetworkSuggestions(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Collection;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    .line 205
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 206
    invoke-direct {p0, p1, v0, p3}, Lcom/android/server/wifi/NetworkSuggestionStoreData;->serializeNetworkSuggestion(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    goto :goto_4

    :cond_14
    return-void
.end method

.method private serializeNetworkSuggestion(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 7

    .line 220
    iget-object p0, p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    .line 222
    const-string v0, "NetworkSuggestion"

    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 225
    const-string v1, "WifiConfiguration"

    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 226
    iget-object v2, p0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-static {p1, v2, p3}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writeToXmlForConfigStore(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 228
    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 230
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v1, :cond_34

    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 231
    invoke-virtual {v1}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_34

    .line 233
    const-string v1, "WifiEnterpriseConfiguration"

    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 235
    iget-object v2, p0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-static {p1, v2, p3}, Lcom/android/server/wifi/util/XmlUtil$WifiEnterpriseConfigXmlUtil;->writeToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiEnterpriseConfig;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 237
    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 239
    :cond_34
    iget-object p3, p0, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-eqz p3, :cond_45

    .line 240
    const-string p3, "PasspointConfiguration"

    invoke-static {p1, p3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 241
    iget-object v1, p0, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-static {p1, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializePasspointConfiguration(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/PasspointConfiguration;)V

    .line 243
    invoke-static {p1, p3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 247
    :cond_45
    iget-boolean p3, p0, Landroid/net/wifi/WifiNetworkSuggestion;->isAppInteractionRequired:Z

    .line 248
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    .line 247
    const-string v1, "IsAppInteractionRequired"

    invoke-static {p1, v1, p3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 249
    iget-boolean p3, p0, Landroid/net/wifi/WifiNetworkSuggestion;->isUserInteractionRequired:Z

    .line 250
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    .line 249
    const-string v1, "IsUserInteractionRequired"

    invoke-static {p1, v1, p3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 251
    iget-boolean p3, p0, Landroid/net/wifi/WifiNetworkSuggestion;->isUserAllowedToManuallyConnect:Z

    .line 252
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    .line 251
    const-string v1, "IsUserAllowedToManuallyConnect"

    invoke-static {p1, v1, p3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 253
    iget-boolean p3, p0, Landroid/net/wifi/WifiNetworkSuggestion;->isInitialAutoJoinEnabled:Z

    .line 254
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    .line 253
    const-string v1, "InitializedAutoJoinEnabled"

    invoke-static {p1, v1, p3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 255
    iget-boolean p3, p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    .line 256
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    .line 255
    const-string v1, "AutoJoinEnabled"

    invoke-static {p1, v1, p3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 257
    iget p0, p0, Landroid/net/wifi/WifiNetworkSuggestion;->priorityGroup:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p3, "PriorityGroup"

    invoke-static {p1, p3, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 258
    const-string p0, "ConnectChoice"

    iget-object p3, p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoice:Ljava/lang/String;

    invoke-static {p1, p0, p3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 259
    iget p0, p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoiceRssi:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p2, "ConnectChoiceRssi"

    invoke-static {p1, p2, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 260
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private serializeNetworkSuggestionsMap(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Map;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 13

    if-nez p2, :cond_4

    goto/16 :goto_8f

    .line 174
    :cond_4
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 175
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v1, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    .line 176
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->featureId:Ljava/lang/String;

    .line 177
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-boolean v3, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    .line 178
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v4, v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->maxSize:I

    .line 179
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v5, v5, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    .line 180
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v6, v6, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    .line 182
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v0, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    .line 183
    const-string v7, "NetworkSuggestionPerApp"

    invoke-static {p1, v7}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 184
    const-string v8, "SuggestorPackageName"

    invoke-static {p1, v8, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 185
    const-string v1, "SuggestorFeatureId"

    invoke-static {p1, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 186
    const-string v1, "SuggestorHasUserApproved"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 187
    const-string v1, "SuggestorMaxSize"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 188
    const-string v1, "SuggestorUid"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 189
    const-string v1, "SuggestorCarrierId"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 190
    invoke-direct {p0, p1, v0, p3}, Lcom/android/server/wifi/NetworkSuggestionStoreData;->serializeExtNetworkSuggestions(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Collection;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 191
    invoke-static {p1, v7}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    goto/16 :goto_c

    :cond_8f
    :goto_8f
    return-void
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 6

    .line 137
    iget-object v0, p0, Lcom/android/server/wifi/NetworkSuggestionStoreData;->mDataSource:Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;

    if-nez p1, :cond_a

    .line 134
    sget-object p0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;->fromDeserialized(Ljava/util/Map;)V

    return-void

    .line 138
    :cond_a
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/NetworkSuggestionStoreData;->parseNetworkSuggestionsMap(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Ljava/util/Map;

    move-result-object p0

    .line 137
    invoke-interface {v0, p0}, Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;->fromDeserialized(Ljava/util/Map;)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 153
    const-string p0, "NetworkSuggestionMap"

    return-object p0
.end method

.method public getStoreFileId()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 148
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionStoreData;->mDataSource:Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;->hasNewDataToSerialize()Z

    move-result p0

    return p0
.end method

.method public resetData()V
    .registers 1

    .line 143
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionStoreData;->mDataSource:Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;->reset()V

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 4

    .line 125
    iget-object v0, p0, Lcom/android/server/wifi/NetworkSuggestionStoreData;->mDataSource:Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;

    invoke-interface {v0}, Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;->toSerialize()Ljava/util/Map;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/NetworkSuggestionStoreData;->serializeNetworkSuggestionsMap(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Map;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    return-void
.end method
