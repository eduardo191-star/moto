.class public abstract Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;
.super Ljava/lang/Object;
.source "XmlUtil.java"


# direct methods
.method public static parseChannelsFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/util/SparseIntArray;
    .registers 10

    .line 2173
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 2174
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_73

    .line 2177
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    const-string v2, "BandChannel"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    goto :goto_5

    :cond_1b
    const/4 v1, -0x1

    move v2, v1

    :goto_1d
    add-int/lit8 v3, p1, 0x1

    .line 2179
    invoke-static {p0, v3}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v3

    if-nez v3, :cond_6f

    const/4 v3, 0x1

    .line 2180
    new-array v3, v3, [Ljava/lang/String;

    .line 2181
    invoke-static {p0, v3}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    .line 2182
    aget-object v6, v3, v5

    if-eqz v6, :cond_68

    .line 2185
    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    const-string v7, "Channel"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_61

    const-string v7, "Band"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5a

    .line 2193
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Unknown value name found: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v3, v5

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WifiXmlUtil"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1d

    .line 2187
    :cond_5a
    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_1d

    .line 2190
    :cond_61
    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_1d

    .line 2183
    :cond_68
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 2197
    :cond_6f
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_5

    :cond_73
    return-object v0
.end method

.method public static parseClientListFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;
    .registers 8

    .line 2085
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2087
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_49

    const/4 v1, 0x1

    .line 2088
    new-array v1, v1, [Ljava/lang/String;

    .line 2089
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    .line 2090
    aget-object v4, v1, v3

    if-eqz v4, :cond_42

    .line 2093
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    const-string v5, "ClientMacAddress"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_38

    .line 2099
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Unknown value name found: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiXmlUtil"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 2095
    :cond_38
    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    .line 2096
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 2091
    :cond_42
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_49
    return-object v0
.end method

.method public static parseFromXml(Lorg/xmlpull/v1/XmlPullParser;ILcom/android/server/wifi/util/SettingsMigrationDataHolder;ZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Landroid/net/wifi/SoftApConfiguration;
    .registers 31

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 2329
    const-string v2, "WifiXmlUtil"

    new-instance v3, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v3}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>()V

    .line 2342
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 2343
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    const/4 v8, -0x1

    move-object v13, v7

    move-object v15, v13

    move v9, v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    .line 2346
    :goto_1e
    :try_start_1e
    invoke-static/range {p0 .. p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v16
    :try_end_22
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1e .. :try_end_22} :catch_67

    if-nez v16, :cond_36f

    const/16 v16, 0x0

    .line 2347
    :try_start_26
    const-string v6, "name"

    invoke-interface {v0, v7, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_2c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_26 .. :try_end_2c} :catch_36b

    move-object/from16 v17, v7

    const-string v7, "Passphrase"

    move-object/from16 v18, v6

    const/4 v6, 0x1

    if-eqz v18, :cond_2a6

    move/from16 v18, v10

    .line 2348
    :try_start_37
    new-array v10, v6, [Ljava/lang/String;

    .line 2349
    invoke-static {v0, v10}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 2350
    aget-object v20, v10, v16

    invoke-static/range {v20 .. v20}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v20

    if-nez v20, :cond_29e

    move-object/from16 v20, v10

    .line 2353
    aget-object v10, v20, v16

    invoke-virtual {v10}, Ljava/lang/Object;->hashCode()I

    move-result v21

    const-wide/16 v22, -0x1

    const-wide/16 v24, 0x0

    sparse-switch v21, :sswitch_data_3d8

    goto/16 :goto_282

    :sswitch_56
    const-string v7, "ApBand"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2382
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :goto_64
    move v9, v6

    goto/16 :goto_298

    :catch_67
    move-exception v0

    goto/16 :goto_3c4

    .line 2353
    :sswitch_6a
    const-string v7, "HiddenSSID"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2388
    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setHiddenSsid(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_7d
    const-string v7, "AutoShutdownEnabled"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2401
    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setAutoShutdownEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    const/4 v14, 0x1

    goto/16 :goto_298

    .line 2353
    :sswitch_91
    const-string v7, "MaxChannelWidth"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2464
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v7

    if-eqz v7, :cond_298

    .line 2466
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMaxChannelBandwidth(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_aa
    const-string v7, "SecurityType"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2391
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    move v11, v6

    goto/16 :goto_298

    .line 2353
    :sswitch_bb
    const-string v7, "PersistentRandomizedMacAddress"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2458
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v7

    if-eqz v7, :cond_298

    .line 2459
    check-cast v6, Ljava/lang/String;

    .line 2460
    invoke-static {v6}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v6

    .line 2459
    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setRandomizedMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_d4
    const-string v7, "BandOptimization"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2476
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v7

    if-eqz v7, :cond_298

    .line 2477
    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBandOptimizationEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_ed
    const-string v7, "ClientControlByUser"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2419
    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setClientControlByUserEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_100
    const-string v7, "Bssid"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2374
    check-cast v6, Ljava/lang/String;

    .line 2375
    invoke-static {v6}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBssid(Landroid/net/MacAddress;)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-object v15, v6

    goto/16 :goto_298

    .line 2353
    :sswitch_114
    const-string v7, "SSID"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2356
    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setSsid(Ljava/lang/String;)Landroid/net/wifi/SoftApConfiguration$Builder;

    :goto_121
    const/4 v12, 0x1

    goto/16 :goto_298

    .line 2353
    :sswitch_124
    const-string v7, "Band"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2378
    check-cast v6, Ljava/lang/Integer;

    .line 2379
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 2378
    invoke-static {v6}, Lcom/android/server/wifi/util/ApConfigUtil;->convertWifiConfigBandToSoftApConfigBand(I)I

    move-result v6

    goto/16 :goto_64

    .line 2353
    :sswitch_138
    const-string v7, "MacRandomizationSetting"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2428
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v7

    if-eqz v7, :cond_298

    .line 2429
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMacRandomizationSetting(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_151
    const-string v7, "ClientIsolation"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2470
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v7

    if-eqz v7, :cond_298

    .line 2471
    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setClientIsolationEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_16a
    const-string v7, "BridgedModeOpportunisticShutdownEnabled"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2422
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v7

    if-eqz v7, :cond_298

    .line 2423
    check-cast v6, Ljava/lang/Boolean;

    .line 2424
    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    .line 2423
    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBridgedModeOpportunisticShutdownEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_183
    const-string v7, "ShutdownTimeoutMillis"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2406
    instance-of v7, v6, Ljava/lang/Integer;

    if-eqz v7, :cond_197

    .line 2407
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    int-to-long v6, v6

    goto :goto_1a4

    .line 2408
    :cond_197
    instance-of v7, v6, Ljava/lang/Long;

    if-eqz v7, :cond_1a2

    .line 2409
    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    goto :goto_1a4

    :cond_1a2
    move-wide/from16 v6, v24

    :goto_1a4
    cmp-long v10, v6, v24

    if-nez v10, :cond_1b3

    const-wide/32 v19, 0xcb68ac8

    .line 2412
    invoke-static/range {v19 .. v20}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result v10

    if-eqz v10, :cond_1b3

    move-wide/from16 v6, v22

    .line 2416
    :cond_1b3
    invoke-virtual {v3, v6, v7}, Landroid/net/wifi/SoftApConfiguration$Builder;->setShutdownTimeoutMillis(J)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_1b8
    const-string v7, "Wpa2Passphrase"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    goto :goto_22b

    :sswitch_1c1
    const-string v7, "MaxNumberOfClients"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2398
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMaxNumberOfClients(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_1d4
    const-string v7, "UserConfiguration"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2443
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v7

    if-eqz v7, :cond_298

    .line 2444
    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setUserConfiguration(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_1ed
    const-string v7, "80211axEnabled"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2433
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v7

    if-eqz v7, :cond_298

    .line 2434
    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setIeee80211axEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_206
    const-string v7, "BridgedModeOpportunisticShutdownTimeoutMillis"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2448
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v7

    if-eqz v7, :cond_298

    .line 2449
    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    cmp-long v10, v6, v24

    if-nez v10, :cond_220

    move-wide/from16 v6, v22

    .line 2453
    :cond_220
    invoke-virtual {v3, v6, v7}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBridgedModeOpportunisticShutdownTimeoutMillis(J)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_298

    .line 2353
    :sswitch_225
    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2395
    :goto_22b
    move-object v13, v6

    check-cast v13, Ljava/lang/String;

    goto :goto_298

    .line 2353
    :sswitch_22f
    const-string v7, "WifiSsid"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2360
    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v6

    .line 2361
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v7

    if-eqz v7, :cond_248

    .line 2362
    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setWifiSsid(Landroid/net/wifi/WifiSsid;)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_121

    .line 2368
    :cond_248
    invoke-virtual {v6}, Landroid/net/wifi/WifiSsid;->getUtf8Text()Ljava/lang/CharSequence;

    move-result-object v6

    if-eqz v6, :cond_253

    .line 2370
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_255

    :cond_253
    const-string v6, "<unknown ssid>"

    .line 2369
    :goto_255
    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setSsid(Ljava/lang/String;)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_121

    .line 2353
    :sswitch_25a
    const-string v7, "80211beEnabled"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2438
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v7

    if-eqz v7, :cond_298

    .line 2439
    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setIeee80211beEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_298

    .line 2353
    :sswitch_272
    const-string v7, "Channel"

    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_282

    .line 2385
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    move v8, v6

    goto :goto_298

    .line 2481
    :cond_282
    :goto_282
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Ignoring unknown value name "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v20, v16

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_298
    :goto_298
    move-object/from16 v7, v17

    move/from16 v10, v18

    goto/16 :goto_1e

    .line 2351
    :cond_29e
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Missing value name"

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2a6
    move/from16 v18, v10

    .line 2485
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_363

    .line 2490
    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    move-result v10

    sparse-switch v10, :sswitch_data_43a

    :cond_2b5
    move/from16 v7, p3

    move-object/from16 v10, p4

    goto/16 :goto_349

    :sswitch_2bb
    const-string v7, "VendorElements"

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2b5

    .line 2516
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v6

    if-eqz v6, :cond_2e8

    add-int/lit8 v6, v1, 0x1

    .line 2518
    invoke-static {v0, v6}, Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;->parseVendorElementsFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;

    move-result-object v6

    .line 2517
    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setVendorElements(Ljava/util/List;)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_2e8

    .line 2490
    :sswitch_2d3
    const-string v7, "AllowedClientList"

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2b5

    add-int/lit8 v6, v1, 0x1

    .line 2501
    invoke-static {v0, v6}, Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;->parseClientListFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_2e8

    .line 2504
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :cond_2e8
    :goto_2e8
    move/from16 v7, p3

    move-object/from16 v10, p4

    goto/16 :goto_35d

    .line 2490
    :sswitch_2ee
    const-string v7, "BandChannelMap"

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2b5

    .line 2508
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v6

    if-eqz v6, :cond_2e8

    add-int/lit8 v6, v1, 0x1

    .line 2511
    invoke-static {v0, v6}, Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;->parseChannelsFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/util/SparseIntArray;

    move-result-object v6

    .line 2512
    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannels(Landroid/util/SparseIntArray;)Landroid/net/wifi/SoftApConfiguration$Builder;

    move/from16 v7, p3

    move-object/from16 v10, p4

    const/16 v18, 0x1

    goto :goto_35d

    .line 2490
    :sswitch_30c
    const-string v7, "BlockedClientList"

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2b5

    add-int/lit8 v6, v1, 0x1

    .line 2493
    invoke-static {v0, v6}, Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;->parseClientListFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_2e8

    .line 2496
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_2e8

    .line 2490
    :sswitch_322
    const-string v7, "VendorDataList"

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2b5

    .line 2527
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v6

    if-eqz v6, :cond_2e8

    add-int/lit8 v6, v1, 0x1

    .line 2529
    invoke-static {v0, v6}, Lcom/android/server/wifi/util/XmlUtil;->-$$Nest$smparseVendorDataListFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;

    move-result-object v6

    .line 2528
    invoke-virtual {v3, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setVendorData(Ljava/util/List;)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_2e8

    .line 2490
    :sswitch_33a
    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2b5

    move/from16 v7, p3

    move-object/from16 v10, p4

    .line 2523
    invoke-static {v0, v1, v7, v10}, Lcom/android/server/wifi/util/XmlUtil;->-$$Nest$smreadSoftApPassphraseFromXml(Lorg/xmlpull/v1/XmlPullParser;IZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Ljava/lang/String;

    move-result-object v13

    goto :goto_35d

    .line 2533
    :goto_349
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ignoring unknown tag found: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_35d
    move-object/from16 v0, p0

    move/from16 v1, p1

    goto/16 :goto_298

    .line 2488
    :cond_363
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Unexpected null tag found"

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_36b
    move-exception v0

    move-object/from16 v17, v7

    goto :goto_3c4

    :cond_36f
    move-object/from16 v17, v7

    move/from16 v18, v10

    const/16 v16, 0x0

    .line 2538
    invoke-virtual {v3, v4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBlockedClientList(Ljava/util/List;)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 2539
    invoke-virtual {v3, v5}, Landroid/net/wifi/SoftApConfiguration$Builder;->setAllowedClientList(Ljava/util/List;)Landroid/net/wifi/SoftApConfiguration$Builder;

    if-nez v18, :cond_386

    if-nez v8, :cond_383

    .line 2543
    invoke-virtual {v3, v9}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_386

    .line 2545
    :cond_383
    invoke-virtual {v3, v8, v9}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannel(II)Landroid/net/wifi/SoftApConfiguration$Builder;

    :cond_386
    :goto_386
    if-nez v12, :cond_38e

    .line 2551
    const-string v0, "Failed to parse SSID"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v17

    .line 2554
    :cond_38e
    invoke-static {v11}, Lcom/android/server/wifi/util/ApConfigUtil;->isNonPasswordAP(I)Z

    move-result v0

    if-eqz v0, :cond_39a

    move-object/from16 v1, v17

    .line 2555
    invoke-virtual {v3, v1, v11}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_39d

    .line 2557
    :cond_39a
    invoke-virtual {v3, v13, v11}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    :goto_39d
    if-nez v14, :cond_3b2

    .line 2562
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;->retrieveData()Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    move-result-object v0

    if-nez v0, :cond_3ab

    .line 2564
    const-string v0, "No migration data present"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3b2

    .line 2567
    :cond_3ab
    invoke-virtual {v0}, Landroid/net/wifi/WifiMigration$SettingsMigrationData;->isSoftApTimeoutEnabled()Z

    move-result v0

    .line 2566
    invoke-virtual {v3, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setAutoShutdownEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    :cond_3b2
    :goto_3b2
    if-eqz v15, :cond_3bf

    .line 2570
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_3bf

    move/from16 v0, v16

    .line 2572
    invoke-virtual {v3, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMacRandomizationSetting(I)Landroid/net/wifi/SoftApConfiguration$Builder;
    :try_end_3bf
    .catch Ljava/lang/IllegalArgumentException; {:try_start_37 .. :try_end_3bf} :catch_67

    .line 2579
    :cond_3bf
    invoke-virtual {v3}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0

    return-object v0

    .line 2576
    :goto_3c4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Failed to parse configuration "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v17, 0x0

    return-object v17

    :sswitch_data_3d8
    .sparse-switch
        -0x70bbeb1d -> :sswitch_272
        -0x5b122d1c -> :sswitch_25a
        -0x4c0e07b0 -> :sswitch_22f
        -0x487d31d6 -> :sswitch_225
        -0x4177557a -> :sswitch_206
        -0x39a04790 -> :sswitch_1ed
        -0x37eb4535 -> :sswitch_1d4
        -0x36161efc -> :sswitch_1c1
        -0x2dd041ac -> :sswitch_1b8
        -0x264e83cf -> :sswitch_183
        -0xe410600 -> :sswitch_16a
        -0xa4b08dd -> :sswitch_151
        -0x5a94f62 -> :sswitch_138
        0x1f7a55 -> :sswitch_124
        0x26fb7b -> :sswitch_114
        0x3d812bd -> :sswitch_100
        0x11ae4654 -> :sswitch_ed
        0x347d8862 -> :sswitch_d4
        0x38b5722f -> :sswitch_bb
        0x39f82eba -> :sswitch_aa
        0x6df325e7 -> :sswitch_91
        0x73cc1e3c -> :sswitch_7d
        0x752c9045 -> :sswitch_6a
        0x7534c324 -> :sswitch_56
    .end sparse-switch

    :sswitch_data_43a
    .sparse-switch
        -0x487d31d6 -> :sswitch_33a
        -0x2d56c310 -> :sswitch_322
        -0x200f3e0b -> :sswitch_30c
        0x163a1d8e -> :sswitch_2ee
        0x463e66b1 -> :sswitch_2d3
        0x678ace7f -> :sswitch_2bb
    .end sparse-switch
.end method

.method public static parseVendorElementsFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;
    .registers 8

    .line 2145
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2146
    :goto_5
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_4a

    const/4 v1, 0x1

    .line 2147
    new-array v1, v1, [Ljava/lang/String;

    .line 2148
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    .line 2149
    aget-object v4, v1, v3

    if-eqz v4, :cond_43

    .line 2152
    const-string v5, "VendorElement"

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 2153
    check-cast v2, Ljava/lang/String;

    .line 2154
    invoke-static {v2}, Lcom/android/server/wifi/util/InformationElementUtil;->parseInformationElements(Ljava/lang/String;)[Landroid/net/wifi/ScanResult$InformationElement;

    move-result-object v1

    .line 2155
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_5

    .line 2157
    :cond_2d
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Unknown value name found: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiXmlUtil"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 2150
    :cond_43
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_4a
    return-object v0
.end method

.method public static writeChannelsToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/util/SparseIntArray;)V
    .registers 6

    const/4 v0, 0x0

    .line 2213
    :goto_1
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_2c

    .line 2214
    const-string v1, "BandChannel"

    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 2215
    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "Band"

    invoke-static {p0, v3, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2216
    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "Channel"

    invoke-static {p0, v3, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2217
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2c
    return-void
.end method

.method public static writeClientListToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V
    .registers 4

    .line 2115
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/MacAddress;

    .line 2116
    const-string v1, "ClientMacAddress"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4

    :cond_1a
    return-void
.end method

.method public static writeSoftApConfigurationToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/SoftApConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    .line 2232
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 2234
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2233
    const-string v1, "WifiSsid"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2236
    :cond_13
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBssid()Landroid/net/MacAddress;

    move-result-object v0

    if-eqz v0, :cond_26

    .line 2237
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBssid()Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Bssid"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2239
    :cond_26
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_46

    .line 2241
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "ApBand"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2242
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannel()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "Channel"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2244
    :cond_46
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isHiddenSsid()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "HiddenSSID"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2245
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "SecurityType"

    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2246
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/wifi/util/ApConfigUtil;->isNonPasswordAP(I)Z

    move-result v0

    if-nez v0, :cond_71

    .line 2247
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->-$$Nest$smwriteSoftApPassphraseToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 2252
    :cond_71
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getMaxNumberOfClients()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 2251
    const-string v0, "MaxNumberOfClients"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2254
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isClientControlByUserEnabled()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 2253
    const-string v0, "ClientControlByUser"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2256
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isAutoShutdownEnabled()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 2255
    const-string v0, "AutoShutdownEnabled"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2258
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getShutdownTimeoutMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 2257
    const-string v0, "ShutdownTimeoutMillis"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2259
    const-string p2, "BlockedClientList"

    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 2261
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBlockedClientList()Ljava/util/List;

    move-result-object v0

    .line 2260
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;->writeClientListToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V

    .line 2262
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 2264
    const-string p2, "AllowedClientList"

    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 2266
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getAllowedClientList()Ljava/util/List;

    move-result-object v0

    .line 2265
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;->writeClientListToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V

    .line 2267
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 2268
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p2

    if-eqz p2, :cond_10c

    .line 2270
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isBridgedModeOpportunisticShutdownEnabled()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 2269
    const-string v0, "BridgedModeOpportunisticShutdownEnabled"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2272
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getMacRandomizationSetting()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 2271
    const-string v0, "MacRandomizationSetting"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2274
    const-string p2, "BandChannelMap"

    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 2276
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object v0

    .line 2275
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;->writeChannelsToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/util/SparseIntArray;)V

    .line 2277
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 2279
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isIeee80211axEnabled()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 2278
    const-string v0, "80211axEnabled"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2281
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isUserConfiguration()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 2280
    const-string v0, "UserConfiguration"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2283
    :cond_10c
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p2

    if-eqz p2, :cond_15b

    .line 2286
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBridgedModeOpportunisticShutdownTimeoutMillisInternal()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 2284
    const-string v0, "BridgedModeOpportunisticShutdownTimeoutMillis"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2287
    const-string p2, "VendorElements"

    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 2289
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getVendorElementsInternal()Ljava/util/List;

    move-result-object v0

    .line 2288
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil$SoftApConfigurationXmlUtil;->writeVendorElementsSetToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V

    .line 2290
    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 2292
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isIeee80211beEnabled()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 2291
    const-string v0, "80211beEnabled"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2293
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPersistentRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object p2

    if-eqz p2, :cond_14e

    .line 2295
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPersistentRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2294
    const-string v0, "PersistentRandomizedMacAddress"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2299
    :cond_14e
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getMaxChannelBandwidth()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 2298
    const-string v0, "MaxChannelWidth"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2302
    :cond_15b
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p2

    if-eqz p2, :cond_168

    .line 2303
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getVendorData()Ljava/util/List;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/android/server/wifi/util/XmlUtil;->-$$Nest$smwriteVendorDataListToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V

    .line 2305
    :cond_168
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result p2

    if-eqz p2, :cond_17b

    .line 2307
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isClientIsolationEnabled()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 2306
    const-string v0, "ClientIsolation"

    invoke-static {p0, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2309
    :cond_17b
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result p2

    if-eqz p2, :cond_18e

    .line 2311
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isBandOptimizationEnabled()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 2310
    const-string p2, "BandOptimization"

    invoke-static {p0, p2, p1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_18e
    return-void
.end method

.method public static writeVendorElementsSetToXml(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V
    .registers 4

    .line 2129
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ScanResult$InformationElement;

    .line 2130
    const-string v1, "VendorElement"

    .line 2131
    invoke-static {v0}, Lcom/android/server/wifi/util/InformationElementUtil;->toHexString(Landroid/net/wifi/ScanResult$InformationElement;)Ljava/lang/String;

    move-result-object v0

    .line 2130
    invoke-static {p0, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4

    :cond_1a
    return-void
.end method
