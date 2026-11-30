.class public Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;
.super Ljava/lang/Object;
.source "PasspointConfigUserStoreData.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mDataSource:Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;

.field private final mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;Lcom/android/server/wifi/Clock;)V
    .registers 5

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    .line 112
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 113
    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->mDataSource:Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;

    .line 114
    iput-object p4, p0, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->mClock:Lcom/android/server/wifi/Clock;

    return-void
.end method

.method private deserializeProvider(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/android/server/wifi/hotspot2/PasspointProvider;
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/high16 v4, -0x80000000

    const/4 v5, 0x0

    move v14, v4

    move-object v4, v5

    move-object v8, v4

    move-object v9, v8

    move-object v10, v9

    move-object v15, v10

    move-object/from16 v18, v15

    move-object/from16 v19, v18

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v11, 0x0

    const-wide/high16 v12, -0x8000000000000000L

    const/16 v16, 0x0

    const/16 v20, 0x0

    const-wide/high16 v21, -0x8000000000000000L

    .line 296
    :goto_1c
    invoke-static/range {p1 .. p2}, Lcom/android/server/wifi/util/XmlUtil;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v17

    const/16 v23, 0x0

    const-string v6, "PasspointConfigUserStoreData"

    if-eqz v17, :cond_1b0

    .line 297
    const-string v7, "name"

    invoke-interface {v1, v5, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_17e

    move-object/from16 v17, v5

    const/4 v7, 0x1

    .line 299
    new-array v5, v7, [Ljava/lang/String;

    .line 300
    invoke-static {v1, v5}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v24

    .line 301
    aget-object v7, v5, v23

    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v25

    const/16 v26, -0x1

    sparse-switch v25, :sswitch_data_20e

    move-object/from16 v25, v4

    goto/16 :goto_10a

    :sswitch_49
    move-object/from16 v25, v4

    const-string v4, "CaCertificateAliases"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_55

    goto/16 :goto_10a

    :cond_55
    const/16 v26, 0xc

    goto/16 :goto_10a

    :sswitch_59
    move-object/from16 v25, v4

    const-string v4, "IsRestricted"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_65

    goto/16 :goto_10a

    :cond_65
    const/16 v26, 0xb

    goto/16 :goto_10a

    :sswitch_69
    move-object/from16 v25, v4

    const-string v4, "CaCertificateAlias"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_75

    goto/16 :goto_10a

    :cond_75
    const/16 v26, 0xa

    goto/16 :goto_10a

    :sswitch_79
    move-object/from16 v25, v4

    const-string v4, "IsFromSuggestion"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_85

    goto/16 :goto_10a

    :cond_85
    const/16 v26, 0x9

    goto/16 :goto_10a

    :sswitch_89
    move-object/from16 v25, v4

    const-string v4, "IsTrusted"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_95

    goto/16 :goto_10a

    :cond_95
    const/16 v26, 0x8

    goto/16 :goto_10a

    :sswitch_99
    move-object/from16 v25, v4

    const-string v4, "ConnectChoice"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a5

    goto/16 :goto_10a

    :cond_a5
    const/16 v26, 0x7

    goto/16 :goto_10a

    :sswitch_a9
    move-object/from16 v25, v4

    const-string v4, "CreatorUID"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b4

    goto :goto_10a

    :cond_b4
    const/16 v26, 0x6

    goto :goto_10a

    :sswitch_b7
    move-object/from16 v25, v4

    const-string v4, "ConnectChoiceRssi"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c2

    goto :goto_10a

    :cond_c2
    const/16 v26, 0x5

    goto :goto_10a

    :sswitch_c5
    move-object/from16 v25, v4

    const-string v4, "HasEverConnected"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d0

    goto :goto_10a

    :cond_d0
    const/16 v26, 0x4

    goto :goto_10a

    :sswitch_d3
    move-object/from16 v25, v4

    const-string v4, "RemediationCaCertificateAlias"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_de

    goto :goto_10a

    :cond_de
    const/16 v26, 0x3

    goto :goto_10a

    :sswitch_e1
    move-object/from16 v25, v4

    const-string v4, "PackageName"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ec

    goto :goto_10a

    :cond_ec
    const/16 v26, 0x2

    goto :goto_10a

    :sswitch_ef
    move-object/from16 v25, v4

    const-string v4, "ClientPrivateKeyAlias"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_fa

    goto :goto_10a

    :cond_fa
    const/16 v26, 0x1

    goto :goto_10a

    :sswitch_fd
    move-object/from16 v25, v4

    const-string v4, "ProviderID"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_108

    goto :goto_10a

    :cond_108
    move/from16 v26, v23

    :goto_10a
    packed-switch v26, :pswitch_data_244

    .line 344
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "Ignoring unknown value name found "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v5, v5, v23

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_120
    move-object/from16 v4, v25

    goto/16 :goto_17a

    .line 312
    :pswitch_124
    check-cast v24, Ljava/util/List;

    move-object/from16 v4, v24

    goto :goto_17a

    .line 335
    :pswitch_129
    check-cast v24, Ljava/lang/Boolean;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_120

    .line 317
    :pswitch_130
    check-cast v24, Ljava/lang/String;

    move-object/from16 v8, v24

    goto :goto_120

    .line 329
    :pswitch_135
    check-cast v24, Ljava/lang/Boolean;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    move/from16 v16, v4

    goto :goto_120

    .line 332
    :pswitch_13e
    check-cast v24, Ljava/lang/Boolean;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_120

    .line 338
    :pswitch_145
    check-cast v24, Ljava/lang/String;

    move-object/from16 v10, v24

    goto :goto_120

    .line 306
    :pswitch_14a
    check-cast v24, Ljava/lang/Integer;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move v14, v4

    goto :goto_120

    .line 341
    :pswitch_152
    check-cast v24, Ljava/lang/Integer;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move v11, v4

    goto :goto_120

    .line 326
    :pswitch_15a
    check-cast v24, Ljava/lang/Boolean;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    move/from16 v20, v4

    goto :goto_120

    .line 323
    :pswitch_163
    check-cast v24, Ljava/lang/String;

    move-object/from16 v19, v24

    goto :goto_120

    .line 309
    :pswitch_168
    check-cast v24, Ljava/lang/String;

    move-object/from16 v15, v24

    goto :goto_120

    .line 320
    :pswitch_16d
    check-cast v24, Ljava/lang/String;

    move-object/from16 v18, v24

    goto :goto_120

    .line 303
    :pswitch_172
    check-cast v24, Ljava/lang/Long;

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    move-wide v12, v4

    goto :goto_120

    :goto_17a
    move-object/from16 v5, v17

    goto/16 :goto_1c

    :cond_17e
    move-object/from16 v25, v4

    move-object/from16 v17, v5

    .line 348
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "Configuration"

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_19a

    add-int/lit8 v4, p2, 0x1

    .line 350
    invoke-static {v1, v4}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->deserializePasspointConfiguration(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v9

    :goto_194
    move-object/from16 v5, v17

    move-object/from16 v4, v25

    goto/16 :goto_1c

    .line 353
    :cond_19a
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Ignoring unexpected section under Provider: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 354
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 353
    invoke-static {v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_194

    :cond_1b0
    move-object/from16 v25, v4

    move-object/from16 v17, v5

    cmp-long v1, v12, v21

    if-eqz v1, :cond_208

    if-eqz v25, :cond_1c3

    if-nez v8, :cond_1bd

    goto :goto_1c3

    .line 363
    :cond_1bd
    const-string v0, "Should not have valid entry for caCertificateAliases and caCertificateAlias at the same time"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v17

    :cond_1c3
    :goto_1c3
    if-eqz v8, :cond_1ce

    .line 369
    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    goto :goto_1d0

    :cond_1ce
    move-object/from16 v4, v25

    :goto_1d0
    if-eqz v9, :cond_202

    .line 377
    new-instance v8, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    move-object v5, v10

    iget-object v10, v0, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->mKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    move v1, v11

    iget-object v11, v0, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object v0, v0, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->mClock:Lcom/android/server/wifi/Clock;

    const/16 v21, 0x0

    const/16 v23, -0x2

    move-object/from16 v22, v0

    move-object/from16 v17, v4

    invoke-direct/range {v8 .. v23}, Lcom/android/server/wifi/hotspot2/PasspointProvider;-><init>(Landroid/net/wifi/hotspot2/PasspointConfiguration;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiCarrierInfoManager;JILjava/lang/String;ZLjava/util/List;Ljava/lang/String;Ljava/lang/String;ZZLcom/android/server/wifi/Clock;I)V

    .line 382
    invoke-virtual {v8, v5, v1}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setUserConnectChoice(Ljava/lang/String;I)V

    if-eqz v16, :cond_1f3

    .line 384
    invoke-virtual {v8, v2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setTrusted(Z)V

    .line 385
    invoke-virtual {v8, v3}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->setRestricted(Z)V

    return-object v8

    :cond_1f3
    if-nez v2, :cond_1fa

    .line 388
    const-string v0, "non-suggestion passpoint should not be untrusted"

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1fa
    if-eqz v3, :cond_201

    .line 391
    const-string v0, "non-suggestion passpoint should not be restricted"

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_201
    return-object v8

    .line 372
    :cond_202
    const-string v0, "Missing Passpoint configuration"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v17

    .line 359
    :cond_208
    const-string v0, "Missing provider ID"

    invoke-static {v0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v17

    :sswitch_data_20e
    .sparse-switch
        -0x7cf3cd14 -> :sswitch_fd
        -0x7038d997 -> :sswitch_ef
        -0x666bc82f -> :sswitch_e1
        -0x65e7a7a4 -> :sswitch_d3
        -0x5b26d0cf -> :sswitch_c5
        -0x49f55dfe -> :sswitch_b7
        -0x36f75b5c -> :sswitch_a9
        -0x3031e4f5 -> :sswitch_99
        0x16657c4d -> :sswitch_89
        0x22c37d38 -> :sswitch_79
        0x2fc35b97 -> :sswitch_69
        0x3de35945 -> :sswitch_59
        0x4c5ade85 -> :sswitch_49
    .end sparse-switch

    :pswitch_data_244
    .packed-switch 0x0
        :pswitch_172
        :pswitch_16d
        :pswitch_168
        :pswitch_163
        :pswitch_15a
        :pswitch_152
        :pswitch_14a
        :pswitch_145
        :pswitch_13e
        :pswitch_135
        :pswitch_130
        :pswitch_129
        :pswitch_124
    .end packed-switch
.end method

.method private deserializeProviderList(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;
    .registers 5

    .line 262
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 263
    :goto_5
    const-string v1, "Provider"

    invoke-static {p1, v1, p2}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithNameOrEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_17

    add-int/lit8 v1, p2, 0x1

    .line 265
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->deserializeProvider(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/android/server/wifi/hotspot2/PasspointProvider;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_17
    return-object v0
.end method

.method private deserializeUserData(Lorg/xmlpull/v1/XmlPullParser;I)V
    .registers 7

    const/4 v0, 0x1

    .line 238
    new-array v0, v0, [Ljava/lang/String;

    .line 239
    :goto_3
    invoke-static {p1, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionOrEnd(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_39

    const/4 v1, 0x0

    .line 240
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    const-string v3, "ProviderList"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 245
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Ignoring unknown Passpoint user store data "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v0, v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PasspointConfigUserStoreData"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 242
    :cond_2d
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->mDataSource:Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;

    add-int/lit8 v2, p2, 0x1

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->deserializeProviderList(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;->setProviders(Ljava/util/List;)V

    goto :goto_3

    :cond_39
    return-void
.end method

.method private serializeProvider(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/hotspot2/PasspointProvider;)V
    .registers 5

    .line 202
    const-string p0, "Provider"

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 203
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getProviderId()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "ProviderID"

    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 204
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getCreatorUid()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "CreatorUID"

    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 205
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2e

    .line 206
    const-string v0, "PackageName"

    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 208
    :cond_2e
    const-string v0, "CaCertificateAliases"

    .line 209
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getCaCertificateAliases()Ljava/util/List;

    move-result-object v1

    .line 208
    invoke-static {p1, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 210
    const-string v0, "ClientPrivateKeyAlias"

    .line 211
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getClientPrivateKeyAndCertificateAlias()Ljava/lang/String;

    move-result-object v1

    .line 210
    invoke-static {p1, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 212
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getHasEverConnected()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "HasEverConnected"

    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 213
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isFromSuggestion()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "IsFromSuggestion"

    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 214
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isTrusted()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "IsTrusted"

    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 215
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->isRestricted()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "IsRestricted"

    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 216
    const-string v0, "ConnectChoice"

    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConnectChoice()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 217
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConnectChoiceRssi()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "ConnectChoiceRssi"

    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 218
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v0

    if-eqz v0, :cond_9f

    .line 219
    const-string v0, "Configuration"

    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 220
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/server/wifi/hotspot2/PasspointXmlUtils;->serializePasspointConfiguration(Lorg/xmlpull/v1/XmlSerializer;Landroid/net/wifi/hotspot2/PasspointConfiguration;)V

    .line 221
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 223
    :cond_9f
    const-string v0, "RemediationCaCertificateAlias"

    .line 224
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvider;->getRemediationCaCertificateAlias()Ljava/lang/String;

    move-result-object p2

    .line 223
    invoke-static {p1, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 225
    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private serializeProviderList(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V
    .registers 5

    if-nez p2, :cond_3

    return-void

    .line 185
    :cond_3
    const-string v0, "ProviderList"

    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 186
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    .line 187
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->serializeProvider(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/hotspot2/PasspointProvider;)V

    goto :goto_c

    .line 189
    :cond_1c
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private serializeUserData(Lorg/xmlpull/v1/XmlSerializer;)V
    .registers 3

    .line 169
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->mDataSource:Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;

    invoke-interface {v0}, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;->getProviders()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->serializeProviderList(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 133
    :cond_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->deserializeUserData(Lorg/xmlpull/v1/XmlPullParser;I)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 152
    const-string p0, "PasspointConfigData"

    return-object p0
.end method

.method public getStoreFileId()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public resetData()V
    .registers 2

    .line 141
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->mDataSource:Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0, v0}, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData$DataSource;->setProviders(Ljava/util/List;)V

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 3

    .line 121
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointConfigUserStoreData;->serializeUserData(Lorg/xmlpull/v1/XmlSerializer;)V

    return-void
.end method
