.class public abstract Lcom/android/server/wifi/NetworkListStoreData;
.super Ljava/lang/Object;
.source "NetworkListStoreData.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field private mConfigurations:Ljava/util/List;

.field private final mContext:Landroid/content/Context;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public static synthetic $r8$lambda$aRRMtFkRNicpkWGh8r88i3jWs4U(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;
    .registers 1

    .line 147
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V
    .registers 3

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p1, p0, Lcom/android/server/wifi/NetworkListStoreData;->mContext:Landroid/content/Context;

    .line 77
    iput-object p2, p0, Lcom/android/server/wifi/NetworkListStoreData;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    return-void
.end method

.method private parseNetwork(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Landroid/net/wifi/WifiConfiguration;
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v7, p2

    move/from16 v8, p3

    const/4 v9, 0x1

    .line 246
    new-array v10, v9, [Ljava/lang/String;

    const/4 v11, 0x0

    move-object v2, v11

    move-object v12, v2

    move-object v13, v12

    move-object v14, v13

    .line 247
    :goto_10
    invoke-static {v1, v10, v7}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionOrEnd(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;I)Z

    move-result v3

    const/4 v4, 0x2

    const-string v5, "NetworkListStoreData"

    if-eqz v3, :cond_c6

    const/4 v3, 0x0

    .line 248
    aget-object v6, v10, v3

    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v15

    move/from16 v16, v3

    const/4 v3, 0x3

    const/16 v17, -0x1

    sparse-switch v15, :sswitch_data_194

    :goto_2b
    move/from16 v4, v17

    goto :goto_58

    :sswitch_2e
    const-string v4, "WifiEnterpriseConfiguration"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_37

    goto :goto_2b

    :cond_37
    move v4, v3

    goto :goto_58

    :sswitch_39
    const-string v15, "IpConfiguration"

    invoke-virtual {v6, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_58

    goto :goto_2b

    :sswitch_42
    const-string v4, "WifiConfiguration"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4b

    goto :goto_2b

    :cond_4b
    move v4, v9

    goto :goto_58

    :sswitch_4d
    const-string v4, "NetworkStatus"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_56

    goto :goto_2b

    :cond_56
    move/from16 v4, v16

    :cond_58
    :goto_58
    packed-switch v4, :pswitch_data_1a6

    .line 283
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Ignoring unknown tag under Network: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v4, v10, v16

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10

    :pswitch_6f
    if-nez v14, :cond_81

    add-int/lit8 v4, v7, 0x1

    if-lt v8, v3, :cond_79

    move v3, v9

    :goto_76
    move-object/from16 v5, p4

    goto :goto_7c

    :cond_79
    move/from16 v3, v16

    goto :goto_76

    .line 278
    :goto_7c
    invoke-static {v1, v4, v3, v5}, Lcom/android/server/wifi/util/XmlUtil$WifiEnterpriseConfigXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;IZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Landroid/net/wifi/WifiEnterpriseConfig;

    move-result-object v14

    goto :goto_10

    .line 274
    :cond_81
    const-string v0, "Detected duplicate tag for: WifiEnterpriseConfiguration"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v11

    :pswitch_87
    move-object/from16 v5, p4

    if-nez v13, :cond_93

    add-int/lit8 v3, v7, 0x1

    .line 270
    invoke-static {v1, v3}, Lcom/android/server/wifi/util/XmlUtil$IpConfigurationXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/IpConfiguration;

    move-result-object v13

    goto/16 :goto_10

    .line 267
    :cond_93
    const-string v0, "Detected duplicate tag for: IpConfiguration"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v11

    :pswitch_99
    move-object/from16 v5, p4

    if-nez v2, :cond_b0

    add-int/lit8 v2, v7, 0x1

    if-lt v8, v3, :cond_a3

    move v3, v9

    goto :goto_a5

    :cond_a3
    move/from16 v3, v16

    :goto_a5
    const/4 v5, 0x0

    .line 254
    iget-object v6, v0, Lcom/android/server/wifi/NetworkListStoreData;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object/from16 v4, p4

    invoke-static/range {v1 .. v6}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;IZLcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;ZLcom/android/server/wifi/util/WifiPermissionsUtil;)Landroid/util/Pair;

    move-result-object v2

    goto/16 :goto_10

    .line 251
    :cond_b0
    const-string v0, "Detected duplicate tag for: WifiConfiguration"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v11

    :pswitch_b6
    if-nez v12, :cond_c0

    add-int/lit8 v3, v7, 0x1

    .line 263
    invoke-static {v1, v3}, Lcom/android/server/wifi/util/XmlUtil$NetworkSelectionStatusXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v12

    goto/16 :goto_10

    .line 260
    :cond_c0
    const-string v0, "Detected duplicate tag for: NetworkStatus"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v11

    :cond_c6
    if-eqz v2, :cond_18d

    .line 288
    iget-object v1, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v1, :cond_18d

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v2, :cond_18d

    .line 291
    check-cast v1, Ljava/lang/String;

    .line 292
    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    .line 294
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->convertLegacyFieldsToSecurityParamsIfNeeded()V

    .line 297
    iget-object v3, v2, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    if-eqz v3, :cond_ed

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->needsPreSharedKey()Z

    move-result v3

    if-nez v3, :cond_ed

    .line 298
    const-string v1, "preSharedKey set with an invalid KeyMgmt, resetting KeyMgmt to WPA_PSK"

    invoke-static {v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    invoke-virtual {v2, v4}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 301
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v1

    .line 304
    :cond_ed
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v3

    .line 305
    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_110

    .line 308
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Configuration key does not match. Retrieved: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Calculated: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    :cond_110
    iget-object v1, v0, Lcom/android/server/wifi/NetworkListStoreData;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget v3, v2, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v1

    .line 313
    const-string v3, ", creatorUid="

    if-nez v1, :cond_14e

    .line 314
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Invalid creatorUid for saved network "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v2, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v1, 0x3e8

    .line 316
    iput v1, v2, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    .line 317
    iget-object v0, v0, Lcom/android/server/wifi/NetworkListStoreData;->mContext:Landroid/content/Context;

    .line 318
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    goto :goto_17f

    .line 323
    :cond_14e
    iget-object v0, v2, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17f

    .line 324
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Invalid creatorName for saved network "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v2, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", creatorName="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v2, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    iput-object v1, v2, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 330
    :cond_17f
    :goto_17f
    invoke-virtual {v2, v12}, Landroid/net/wifi/WifiConfiguration;->setNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;)V

    .line 331
    invoke-virtual {v2, v13}, Landroid/net/wifi/WifiConfiguration;->setIpConfiguration(Landroid/net/IpConfiguration;)V

    if-eqz v14, :cond_189

    .line 333
    iput-object v14, v2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 335
    :cond_189
    invoke-static {v2}, Lcom/android/server/wifi/WifiConfigurationUtil;->addUpgradableSecurityTypeIfNecessary(Landroid/net/wifi/WifiConfiguration;)Z

    return-object v2

    .line 289
    :cond_18d
    const-string v0, "XML parsing of wifi configuration failed"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v11

    nop

    :sswitch_data_194
    .sparse-switch
        -0x8d99460 -> :sswitch_4d
        0x2c51fc1 -> :sswitch_42
        0x136c26ef -> :sswitch_39
        0x4c9ea020 -> :sswitch_2e
    .end sparse-switch

    :pswitch_data_1a6
    .packed-switch 0x0
        :pswitch_b6
        :pswitch_99
        :pswitch_87
        :pswitch_6f
    .end packed-switch
.end method

.method private parseNetworkList(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Ljava/util/List;
    .registers 9

    .line 209
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 210
    :goto_5
    const-string v1, "Network"

    invoke-static {p1, v1, p2}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithNameOrEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_20

    add-int/lit8 v1, p2, 0x1

    .line 216
    :try_start_f
    invoke-direct {p0, p1, v1, p3, p4}, Lcom/android/server/wifi/NetworkListStoreData;->parseNetwork(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 217
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_16} :catch_17

    goto :goto_5

    :catch_17
    move-exception v1

    .line 220
    const-string v2, "NetworkListStoreData"

    const-string v3, "Failed to parse network config. Skipping..."

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_5

    :cond_20
    return-object v0
.end method

.method private serializeNetwork(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 6

    .line 165
    const-string p0, "Network"

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 168
    const-string v0, "WifiConfiguration"

    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 169
    invoke-static {p1, p2, p3}, Lcom/android/server/wifi/util/XmlUtil$WifiConfigurationXmlUtil;->writeToXmlForConfigStore(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 170
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 173
    const-string v0, "NetworkStatus"

    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 174
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil$NetworkSelectionStatusXmlUtil;->writeToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;)V

    .line 175
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 178
    const-string v0, "IpConfiguration"

    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 179
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getIpConfiguration()Landroid/net/IpConfiguration;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil$IpConfigurationXmlUtil;->writeToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/IpConfiguration;)V

    .line 180
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 183
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_46

    .line 184
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_46

    .line 185
    const-string v0, "WifiEnterpriseConfiguration"

    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 187
    iget-object p2, p2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-static {p1, p2, p3}, Lcom/android/server/wifi/util/XmlUtil$WifiEnterpriseConfigXmlUtil;->writeToXml(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiEnterpriseConfig;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 188
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 191
    :cond_46
    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private serializeNetworkList(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    if-nez p2, :cond_3

    goto :goto_23

    .line 147
    :cond_3
    new-instance v0, Lcom/android/server/wifi/NetworkListStoreData$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/wifi/NetworkListStoreData$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v0

    invoke-static {p2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 148
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_13
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiConfiguration;

    .line 149
    invoke-direct {p0, p1, v0, p3}, Lcom/android/server/wifi/NetworkListStoreData;->serializeNetwork(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    goto :goto_13

    :cond_23
    :goto_23
    return-void
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 96
    :cond_3
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/NetworkListStoreData;->parseNetworkList(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/NetworkListStoreData;->mConfigurations:Ljava/util/List;

    return-void
.end method

.method public getConfigurations()Ljava/util/List;
    .registers 1

    .line 125
    iget-object p0, p0, Lcom/android/server/wifi/NetworkListStoreData;->mConfigurations:Ljava/util/List;

    if-nez p0, :cond_9

    .line 126
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    :cond_9
    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 112
    const-string p0, "NetworkList"

    return-object p0
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public resetData()V
    .registers 2

    const/4 v0, 0x0

    .line 101
    iput-object v0, p0, Lcom/android/server/wifi/NetworkListStoreData;->mConfigurations:Ljava/util/List;

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 4

    .line 84
    iget-object v0, p0, Lcom/android/server/wifi/NetworkListStoreData;->mConfigurations:Ljava/util/List;

    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/NetworkListStoreData;->serializeNetworkList(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    return-void
.end method

.method public setConfigurations(Ljava/util/List;)V
    .registers 2

    .line 116
    iput-object p1, p0, Lcom/android/server/wifi/NetworkListStoreData;->mConfigurations:Ljava/util/List;

    return-void
.end method
